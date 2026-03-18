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

class LiftCallRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.up = null;
      this.target_floor = null;
      this.current_floor = null;
    }
    else {
      if (initObj.hasOwnProperty('up')) {
        this.up = initObj.up
      }
      else {
        this.up = false;
      }
      if (initObj.hasOwnProperty('target_floor')) {
        this.target_floor = initObj.target_floor
      }
      else {
        this.target_floor = 0;
      }
      if (initObj.hasOwnProperty('current_floor')) {
        this.current_floor = initObj.current_floor
      }
      else {
        this.current_floor = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LiftCallRequest
    // Serialize message field [up]
    bufferOffset = _serializer.bool(obj.up, buffer, bufferOffset);
    // Serialize message field [target_floor]
    bufferOffset = _serializer.uint8(obj.target_floor, buffer, bufferOffset);
    // Serialize message field [current_floor]
    bufferOffset = _serializer.uint8(obj.current_floor, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LiftCallRequest
    let len;
    let data = new LiftCallRequest(null);
    // Deserialize message field [up]
    data.up = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [target_floor]
    data.target_floor = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [current_floor]
    data.current_floor = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 3;
  }

  static datatype() {
    // Returns string type for a service object
    return 'lift_comm/LiftCallRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b187543a11d6f83455c1f963215deada';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    bool up
    uint8 target_floor
    uint8 current_floor
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new LiftCallRequest(null);
    if (msg.up !== undefined) {
      resolved.up = msg.up;
    }
    else {
      resolved.up = false
    }

    if (msg.target_floor !== undefined) {
      resolved.target_floor = msg.target_floor;
    }
    else {
      resolved.target_floor = 0
    }

    if (msg.current_floor !== undefined) {
      resolved.current_floor = msg.current_floor;
    }
    else {
      resolved.current_floor = 0
    }

    return resolved;
    }
};

class LiftCallResponse {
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
    // Serializes a message object of type LiftCallResponse
    // Serialize message field [roger]
    bufferOffset = _serializer.bool(obj.roger, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LiftCallResponse
    let len;
    let data = new LiftCallResponse(null);
    // Deserialize message field [roger]
    data.roger = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'lift_comm/LiftCallResponse';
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
    const resolved = new LiftCallResponse(null);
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
  Request: LiftCallRequest,
  Response: LiftCallResponse,
  md5sum() { return 'bcfa274779fd2ca958e7af2ca3a9235e'; },
  datatype() { return 'lift_comm/LiftCall'; }
};
