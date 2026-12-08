;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.input.automation.robot

(defclass InputRobotInterface (JObject)
  ())

(defun InputRobotInterface.jnew_0 ()
  (let ((this (make-instance 'InputRobotInterface)))
    (InputRobotInterface.jinit_0 this)
    this))

(defun InputRobotInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this InputRobotInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getHelpSet_0) (cl-defgeneric jm_getHelpSet_0 (this)))
(cl-defmethod jm_getHelpSet_0 ((this InputRobotInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHelpSet")))

    
(unless (fboundp 'jm_createScreenCapture_1) (cl-defgeneric jm_createScreenCapture_1 (this p1)))
(cl-defmethod jm_createScreenCapture_1 ((this InputRobotInterface) l_screenRect)
  (JR.throw (JR.newException "AbstractMethodError" "createScreenCapture")))

    
(unless (fboundp 'jm_delay_1) (cl-defgeneric jm_delay_1 (this p1)))
(cl-defmethod jm_delay_1 ((this InputRobotInterface) l_ms)
  (JR.throw (JR.newException "AbstractMethodError" "delay")))

    
(unless (fboundp 'jm_getAutoDelay_0) (cl-defgeneric jm_getAutoDelay_0 (this)))
(cl-defmethod jm_getAutoDelay_0 ((this InputRobotInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getAutoDelay")))

    
(unless (fboundp 'jm_getPixelColor_2) (cl-defgeneric jm_getPixelColor_2 (this p1 p2)))
(cl-defmethod jm_getPixelColor_2 ((this InputRobotInterface) l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "getPixelColor")))

    
(unless (fboundp 'jm_isAutoWaitForIdle_0) (cl-defgeneric jm_isAutoWaitForIdle_0 (this)))
(cl-defmethod jm_isAutoWaitForIdle_0 ((this InputRobotInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isAutoWaitForIdle")))

    
(unless (fboundp 'jm_keyPress_1) (cl-defgeneric jm_keyPress_1 (this p1)))
(cl-defmethod jm_keyPress_1 ((this InputRobotInterface) l_keycode)
  (JR.throw (JR.newException "AbstractMethodError" "keyPress")))

    
(unless (fboundp 'jm_keyRelease_1) (cl-defgeneric jm_keyRelease_1 (this p1)))
(cl-defmethod jm_keyRelease_1 ((this InputRobotInterface) l_keycode)
  (JR.throw (JR.newException "AbstractMethodError" "keyRelease")))

    
(unless (fboundp 'jm_getMousePoint_0) (cl-defgeneric jm_getMousePoint_0 (this)))
(cl-defmethod jm_getMousePoint_0 ((this InputRobotInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMousePoint")))

    
(unless (fboundp 'jm_mouseMove_2) (cl-defgeneric jm_mouseMove_2 (this p1 p2)))
(cl-defmethod jm_mouseMove_2 ((this InputRobotInterface) l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "mouseMove")))

    
(unless (fboundp 'jm_mousePress_1) (cl-defgeneric jm_mousePress_1 (this p1)))
(cl-defmethod jm_mousePress_1 ((this InputRobotInterface) l_buttons)
  (JR.throw (JR.newException "AbstractMethodError" "mousePress")))

    
(unless (fboundp 'jm_mouseRelease_1) (cl-defgeneric jm_mouseRelease_1 (this p1)))
(cl-defmethod jm_mouseRelease_1 ((this InputRobotInterface) l_buttons)
  (JR.throw (JR.newException "AbstractMethodError" "mouseRelease")))

    
(unless (fboundp 'jm_mouseWheel_1) (cl-defgeneric jm_mouseWheel_1 (this p1)))
(cl-defmethod jm_mouseWheel_1 ((this InputRobotInterface) l_wheelAmt)
  (JR.throw (JR.newException "AbstractMethodError" "mouseWheel")))

    
(unless (fboundp 'jm_setAutoDelay_1) (cl-defgeneric jm_setAutoDelay_1 (this p1)))
(cl-defmethod jm_setAutoDelay_1 ((this InputRobotInterface) l_ms)
  (JR.throw (JR.newException "AbstractMethodError" "setAutoDelay")))

    
(unless (fboundp 'jm_setAutoWaitForIdle_1) (cl-defgeneric jm_setAutoWaitForIdle_1 (this p1)))
(cl-defmethod jm_setAutoWaitForIdle_1 ((this InputRobotInterface) l_isOn)
  (JR.throw (JR.newException "AbstractMethodError" "setAutoWaitForIdle")))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this InputRobotInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toString")))

    
(unless (fboundp 'jm_waitForIdle_0) (cl-defgeneric jm_waitForIdle_0 (this)))
(cl-defmethod jm_waitForIdle_0 ((this InputRobotInterface))
  (JR.throw (JR.newException "AbstractMethodError" "waitForIdle")))

    
(unless (fboundp 'jm_mouseMove_1) (cl-defgeneric jm_mouseMove_1 (this p1)))
(cl-defmethod jm_mouseMove_1 ((this InputRobotInterface) l_point)
  (JR.throw (JR.newException "AbstractMethodError" "mouseMove")))

    
(unless (fboundp 'jm_mouseMoveToTarget_1) (cl-defgeneric jm_mouseMoveToTarget_1 (this p1)))
(cl-defmethod jm_mouseMoveToTarget_1 ((this InputRobotInterface) l_rectangle)
  (JR.throw (JR.newException "AbstractMethodError" "mouseMoveToTarget")))

    
(unless (fboundp 'jm_mouseMoveToTarget_3) (cl-defgeneric jm_mouseMoveToTarget_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseMoveToTarget_3 ((this InputRobotInterface) l_rectangle l_x l_y)
  (JR.throw (JR.newException "AbstractMethodError" "mouseMoveToTarget")))


(JR.classPackage "InputRobotInterface" "org.allbinary.input.automation.robot")

