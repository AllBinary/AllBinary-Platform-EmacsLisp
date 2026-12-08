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
;;;; package org.allbinary.input.motion.button

(defclass TouchButtonRecognizer (JObject)
  ((f_logUtil :initform nil)
   (f_rectangleCollisionUtil :initform nil)
   (f_upGameKeyEventHandler :initform nil)
   (f_downGameKeyEventHandler :initform nil)
   (f_lastPressedTouchButtonInput :initform nil)
   (f_currentlyPressedTouchButtonSingleton :initform nil)
   (f_releaseHelper :initform nil)))

    
(defun TouchButtonRecognizer.jnew_0 ()
  (let ((this (make-instance 'TouchButtonRecognizer)))
    (TouchButtonRecognizer.jinit_0 this)
    this))

(defun TouchButtonRecognizer.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_upGameKeyEventHandler) (UpGameKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_downGameKeyEventHandler) (DownGameKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_lastPressedTouchButtonInput) (slot-value (BasicTouchInputFactory.jm_getInstance_0) 'f_NONE))
    (setf (slot-value this 'f_currentlyPressedTouchButtonSingleton) (CurrentlyPressedTouchButtonSingleton.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (if (jm_isMultiTouch_0 (TouchScreenFactory.jm_getInstance_0))
            (progn
            (setf (JR.lexicalField this 'f_releaseHelper) (MultitouchReleaseHelper.jnew_1 this)))
            (progn
            (setf (JR.lexicalField this 'f_releaseHelper) (ReleaseHelper.jnew_1 this))))))
  this)

    
(unless (fboundp 'jm_processRelease_2) (cl-defgeneric jm_processRelease_2 (this p1 p2)))
(cl-defmethod jm_processRelease_2 ((this TouchButtonRecognizer) l_touchButtonInput l_deviceId)
  (let (l_gameKeyEvent)
    (cl-block jreturn
        (jm_release_2 (JR.lexicalField this 'f_releaseHelper) l_touchButtonInput l_deviceId)
        (setf l_gameKeyEvent (jm_getGameKeyEvent_0 l_touchButtonInput))
        (jm_fireEvent_1 (JR.lexicalField this 'f_upGameKeyEventHandler) l_gameKeyEvent)
        (jm_fireEvent_1 (jm_getInstanceForDevice_1 (JR.lexicalField this 'f_upGameKeyEventHandler) l_deviceId) l_gameKeyEvent)
        (jm_remove_1 (JR.lexicalField this 'f_currentlyPressedTouchButtonSingleton) l_touchButtonInput))))

    
(unless (fboundp 'jm_releaseTouchButtonInput_3) (cl-defgeneric jm_releaseTouchButtonInput_3 (this p1 p2 p3)))
(cl-defmethod jm_releaseTouchButtonInput_3 ((this TouchButtonRecognizer) l_x l_y l_deviceId)
  (let (l_touchButtonInput l_list l_rectangle l_point l_touchButton l_index)
    (cl-block jreturn
        (setf l_touchButtonInput (JR.lexicalField this 'f_lastPressedTouchButtonInput))
        (if (jm_contains_1 (JR.lexicalField this 'f_currentlyPressedTouchButtonSingleton) l_touchButtonInput)
            (progn
            (setf (JR.lexicalField this 'f_lastPressedTouchButtonInput) (slot-value (BasicTouchInputFactory.jm_getInstance_0) 'f_NONE))
            (jm_processRelease_2 this l_touchButtonInput l_deviceId)
            (cl-return-from jreturn t))
            (progn
            (setf l_list (jm_getList_0 (TouchButtonFactory.jm_getInstance_0)))
            (setf l_rectangle nil)
            (setf l_point nil)
            (setf l_touchButton nil)
            (progn
                (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (setf l_touchButton (aref (slot-value l_list 'f_objectArray) l_index))
                (setf l_rectangle (jm_getRectangle_0 l_touchButton))
                (setf l_point (jm_getPoint_0 l_rectangle))
                (if (jm_isInside_6 (JR.lexicalField this 'f_rectangleCollisionUtil) (jm_getX_0 l_point) (jm_getY_0 l_point) (jm_getMaxX_0 l_rectangle) (jm_getMaxY_0 l_rectangle) l_x l_y)
                    (progn
                    (setf l_touchButtonInput (jm_getTouchButtonInput_0 l_touchButton))
                    (jm_processRelease_2 this l_touchButtonInput l_deviceId)
                    (cl-return-from jreturn t))))
                    (setf l_index (JR.i32 (- l_index 1))))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_pressTouchButtonInput_3) (cl-defgeneric jm_pressTouchButtonInput_3 (this p1 p2 p3)))
(cl-defmethod jm_pressTouchButtonInput_3 ((this TouchButtonRecognizer) l_x l_y l_deviceId)
  (let (l_list l_rectangle l_point l_touchButton l_touchButtonInput l_gameKeyEvent l_index)
    (cl-block jreturn
        (setf l_list (jm_getList_0 (TouchButtonFactory.jm_getInstance_0)))
        (setf l_rectangle nil)
        (setf l_point nil)
        (setf l_touchButton nil)
        (setf l_touchButtonInput nil)
        (setf l_gameKeyEvent nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_touchButton (aref (slot-value l_list 'f_objectArray) l_index))
            (setf l_rectangle (jm_getRectangle_0 l_touchButton))
            (setf l_point (jm_getPoint_0 l_rectangle))
            (if (jm_isInside_6 (JR.lexicalField this 'f_rectangleCollisionUtil) (jm_getX_0 l_point) (jm_getY_0 l_point) (jm_getMaxX_0 l_rectangle) (jm_getMaxY_0 l_rectangle) l_x l_y)
                (progn
                (setf l_touchButtonInput (jm_getTouchButtonInput_0 l_touchButton))
                (if (not (jm_contains_1 (JR.lexicalField this 'f_currentlyPressedTouchButtonSingleton) l_touchButtonInput))
                    (progn
                    (jm_release_2 (JR.lexicalField this 'f_releaseHelper) l_touchButtonInput l_deviceId)
                    (setf (JR.lexicalField this 'f_lastPressedTouchButtonInput) l_touchButtonInput)
                    (jm_add_1 (JR.lexicalField this 'f_currentlyPressedTouchButtonSingleton) l_touchButtonInput)
                    (setf l_gameKeyEvent (jm_getGameKeyEvent_0 l_touchButtonInput))
                    (jm_fireEvent_1 (JR.lexicalField this 'f_downGameKeyEventHandler) l_gameKeyEvent)
                    (jm_fireEvent_1 (jm_getInstanceForDevice_1 (JR.lexicalField this 'f_downGameKeyEventHandler) l_deviceId) l_gameKeyEvent)))
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn nil))))


(JR.classPackage "TouchButtonRecognizer" "org.allbinary.input.motion.button")

