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

class LiftEnterPermissionRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.can_enter = null;
    }
    else {
      if (initObj.hasOwnProperty('can_enter')) {
        this.can_enter = initObj.can_enter
      }
      else {
        this.can_enter = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LiftEnterPermissionRequest
    // Serialize message field [can_enter]
    bufferOffset = _serializer.bool(obj.can_enter, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LiftEnterPermissionRequest
    let len;
    let data = new LiftEnterPermissionRequest(null);
    // Deserialize message field [can_enter]
    data.can_enter = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'lift_comm/LiftEnterPermissionRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '918f3c1dfec8f9f6c20b5544cd75d446';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    bool can_enter
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new LiftEnterPermissionRequest(null);
    if (msg.can_enter !== undefined) {
      resolved.can_enter = msg.can_enter;
    }
    else {
      resolved.can_enter = false
    }

    return resolved;
    }
};

class LiftEnterPermissionResponse {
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
    // Serializes a message object of type LiftEnterPermissionResponse
    // Serialize message field [roger]
    bufferOffset = _serializer.bool(obj.roger, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LiftEnterPermissionResponse
    let len;
    let data = new LiftEnterPermissionResponse(null);
    // Deserialize message field [roger]
    data.roger = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'lift_comm/LiftEnterPermissionResponse';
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
    const resolved = new LiftEnterPermissionResponse(null);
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
  Request: LiftEnterPermissionRequest,
  Response: LiftEnterPermissionResponse,
  md5sum() { return 'c59adb84441357144b3ced8b35753345'; },
  datatype() { return 'lift_comm/LiftEnterPermission'; }
};
