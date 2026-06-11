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

class StateInquiryRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.state_inquiry = null;
    }
    else {
      if (initObj.hasOwnProperty('state_inquiry')) {
        this.state_inquiry = initObj.state_inquiry
      }
      else {
        this.state_inquiry = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type StateInquiryRequest
    // Serialize message field [state_inquiry]
    bufferOffset = _serializer.bool(obj.state_inquiry, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type StateInquiryRequest
    let len;
    let data = new StateInquiryRequest(null);
    // Deserialize message field [state_inquiry]
    data.state_inquiry = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'lift_comm/StateInquiryRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '3ee6060d71fb67b7d0fef3f40dae373e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    bool state_inquiry
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new StateInquiryRequest(null);
    if (msg.state_inquiry !== undefined) {
      resolved.state_inquiry = msg.state_inquiry;
    }
    else {
      resolved.state_inquiry = false
    }

    return resolved;
    }
};

class StateInquiryResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.door_open = null;
      this.current_floor = null;
      this.up_down_state = null;
    }
    else {
      if (initObj.hasOwnProperty('door_open')) {
        this.door_open = initObj.door_open
      }
      else {
        this.door_open = false;
      }
      if (initObj.hasOwnProperty('current_floor')) {
        this.current_floor = initObj.current_floor
      }
      else {
        this.current_floor = 0;
      }
      if (initObj.hasOwnProperty('up_down_state')) {
        this.up_down_state = initObj.up_down_state
      }
      else {
        this.up_down_state = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type StateInquiryResponse
    // Serialize message field [door_open]
    bufferOffset = _serializer.bool(obj.door_open, buffer, bufferOffset);
    // Serialize message field [current_floor]
    bufferOffset = _serializer.uint8(obj.current_floor, buffer, bufferOffset);
    // Serialize message field [up_down_state]
    bufferOffset = _serializer.uint8(obj.up_down_state, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type StateInquiryResponse
    let len;
    let data = new StateInquiryResponse(null);
    // Deserialize message field [door_open]
    data.door_open = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [current_floor]
    data.current_floor = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [up_down_state]
    data.up_down_state = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 3;
  }

  static datatype() {
    // Returns string type for a service object
    return 'lift_comm/StateInquiryResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'eefc40660577c637d5b986923a855983';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Response
    bool door_open
    uint8 current_floor
    uint8 up_down_state
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new StateInquiryResponse(null);
    if (msg.door_open !== undefined) {
      resolved.door_open = msg.door_open;
    }
    else {
      resolved.door_open = false
    }

    if (msg.current_floor !== undefined) {
      resolved.current_floor = msg.current_floor;
    }
    else {
      resolved.current_floor = 0
    }

    if (msg.up_down_state !== undefined) {
      resolved.up_down_state = msg.up_down_state;
    }
    else {
      resolved.up_down_state = 0
    }

    return resolved;
    }
};

module.exports = {
  Request: StateInquiryRequest,
  Response: StateInquiryResponse,
  md5sum() { return '36d26c1d11a2d676c20f7077becd357d'; },
  datatype() { return 'lift_comm/StateInquiry'; }
};
