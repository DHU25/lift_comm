// Auto-generated. Do not edit!

// (in-package lift_comm.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class LiftLeftRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.left = null;
    }
    else {
      if (initObj.hasOwnProperty('left')) {
        this.left = initObj.left
      }
      else {
        this.left = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LiftLeftRequest
    // Serialize message field [left]
    bufferOffset = _serializer.bool(obj.left, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LiftLeftRequest
    let len;
    let data = new LiftLeftRequest(null);
    // Deserialize message field [left]
    data.left = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'lift_comm/LiftLeftRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'a3c9f31db604db85c8abb1716c0435ef';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    bool left
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new LiftLeftRequest(null);
    if (msg.left !== undefined) {
      resolved.left = msg.left;
    }
    else {
      resolved.left = false
    }

    return resolved;
    }
};

class LiftLeftResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.roger = null;
    }
    else {
      if (initObj.hasOwnProperty('roger')) {
        this.roger = initObj.roger
      }
      else {
        this.roger = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LiftLeftResponse
    // Serialize message field [roger]
    bufferOffset = _serializer.bool(obj.roger, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LiftLeftResponse
    let len;
    let data = new LiftLeftResponse(null);
    // Deserialize message field [roger]
    data.roger = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'lift_comm/LiftLeftResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '79bdd40a1a6d479c85d1f4de9a283cae';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Response
    bool roger
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new LiftLeftResponse(null);
    if (msg.roger !== undefined) {
      resolved.roger = msg.roger;
    }
    else {
      resolved.roger = false
    }

    return resolved;
    }
};

module.exports = {
  Request: LiftLeftRequest,
  Response: LiftLeftResponse,
  md5sum() { return '522c0927ced0e3e160206e6c44b85424'; },
  datatype() { return 'lift_comm/LiftLeft'; }
};
