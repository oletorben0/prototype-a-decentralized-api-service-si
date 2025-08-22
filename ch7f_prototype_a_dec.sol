pragma solidity ^0.8.0;

/**
 * @title Decentralized API Service Simulator
 * @author [Your Name]
 * @notice This contract simulates a decentralized API service, allowing clients to request and receive data from a network of node providers.
 * @dev This contract is for demonstration purposes only and should not be used in production without further development and testing.
 */

contract DecentralizedAPIService {
    // Mapping of node providers and their corresponding API endpoints
    mapping (address => string) public nodeEndpoints;

    // Mapping of client requests and their corresponding node providers
    mapping (bytes32 => address) public clientRequests;

    // Event emitted when a client requests data from a node provider
    event RequestData(bytes32 requestId, address client, string endpoint);

    // Event emitted when a node provider responds with data to a client
    event RespondData(bytes32 requestId, address node, string data);

    // Function to register a node provider and their API endpoint
    function registerNode(string memory _endpoint) public {
        nodeEndpoints[msg.sender] = _endpoint;
    }

    // Function to request data from a node provider
    function requestData(string memory _endpoint) public {
        bytes32 requestId = keccak256(abi.encodePacked(_endpoint, msg.sender));
        clientRequests[requestId] = msg.sender;
        emit RequestData(requestId, msg.sender, _endpoint);
    }

    // Function to respond with data to a client request
    function respondData(bytes32 _requestId, string memory _data) public {
        address client = clientRequests[_requestId];
        emit RespondData(_requestId, msg.sender, _data);
        delete clientRequests[_requestId];
    }
}