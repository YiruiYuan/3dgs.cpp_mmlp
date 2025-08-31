#ifndef GSSCENE_H
#define GSSCENE_H

#include <filesystem>
#include <iostream>
#include <glm/glm.hpp>
#include "vulkan/VulkanContext.h"
#include "vulkan/Buffer.h"
#include "string"
#include "vector"
#include "chrono"

struct PlyProperty {
    std::string type;
    std::string name;
};

struct PlyHeader {
    std::string format;
    int numVertices;
    int numFaces;
    std::vector<PlyProperty> vertexProperties;
    std::vector<PlyProperty> faceProperties;
};

class GSScene {
public:
    explicit GSScene(const std::string& folder_path)
        : folder_path(folder_path) {
        // check if folder_path exists
        if (!std::filesystem::exists(folder_path)) {
            throw std::runtime_error("Folder does not exist: " + folder_path);
        }

        // load all ply files in folder_path
        for (const auto& entry : std::filesystem::directory_iterator(folder_path)) {
            if (entry.path().extension() == ".ply") {
                ply_files.push_back(entry.path().string());
            }
        }

        std::sort(ply_files.begin(), ply_files.end());
        if(ply_files.size() == 0) {
            throw std::runtime_error("No ply files found in folder: " + folder_path);
        }

        current_frame = 0;
        last_frame_time = std::chrono::high_resolution_clock::now();
    }

    void load(const std::shared_ptr<VulkanContext>& context);

    void loadNextFrame(const std::shared_ptr<VulkanContext>& context);
    void loadTestScene(const std::shared_ptr<VulkanContext>& context);

    uint64_t getNumVertices() const {
        return header.numVertices;
    }

    bool shouldLoadNextFrame() {
        auto now = std::chrono::high_resolution_clock::now();
        auto elapsed = std::chrono::duration_cast<std::chrono::milliseconds>(now - last_frame_time);
        if (elapsed >= std::chrono::milliseconds(50)){
            last_frame_time = now;
            return true;
        }
        return false;
    }

    struct Vertex {
        glm::vec4 position;
        glm::vec4 scale_opacity;
        glm::vec4 rotation;
        float shs[48];
    };

    struct Cov3DUpperRight {
        float mat[6];
    };

    std::shared_ptr<Buffer> vertexBuffer;
    std::shared_ptr<Buffer> cov3DBuffer;
private:
    std::string filename;
    std::string folder_path;
    std::vector<std::string> ply_files;
    size_t current_frame;
    PlyHeader header;
    std::chrono::time_point<std::chrono::high_resolution_clock> last_frame_time;

    std::shared_ptr<Buffer> createStagingBuffer(const std::shared_ptr<VulkanContext>& sharedPtr, unsigned long i);

    void loadPlyHeader(std::ifstream& ifstream);

    static std::shared_ptr<Buffer> createBuffer(const std::shared_ptr<VulkanContext>& sharedPtr, size_t i);

    void precomputeCov3D(const std::shared_ptr<VulkanContext>& context);
};



#endif //GSSCENE_H
