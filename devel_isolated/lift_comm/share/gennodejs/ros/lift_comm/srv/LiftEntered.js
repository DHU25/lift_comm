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

class LiftEnteredRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.entered = null;
    }
    else {
      if (initObj.hasOwnProperty('entered')) {
        this.entered = initObj.entered
      }
      else {
        this.entered = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type LiftEnteredRequest
    // Serialize message field [entered]
    bufferOffset = _serializer.bool(obj.entered, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LiftEnteredRequest
    let len;
    let data = new LiftEnteredRequest(null);
    // Deserialize message field [entered]
    data.entered = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'lift_comm/LiftEnteredRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '6088c7927ea3528e051190a1a4426672';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    bool entered
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new LiftEnteredRequest(null);
    if (msg.entered !== undefined) {
      resolved.entered = msg.entered;
    }
    else {
      resolved.entered = false
    }

    return resolved;
    }
};

class LiftEnteredResponse {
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
    // Serializes a message object of type LiftEnteredResponse
    // Serialize message field [roger]
    bufferOffset = _serializer.bool(obj.roger, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type LiftEnteredResponse
    let len;
    let data = new LiftEnteredResponse(null);
    // Deserialize message field [roger]
    data.roger = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'lift_comm/LiftEnteredResponse';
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
    const resolved = new LiftEnteredResponse(null);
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
  Request: LiftEnteredRequest,
  Response: LiftEnteredResponse,
  md5sum() { return 'a195966ece24d1f0aa5b122c0a0defb2'; },
  datatype() { return 'lift_comm/LiftEntered'; }
};
