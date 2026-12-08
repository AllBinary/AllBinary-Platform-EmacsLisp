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
;;;; package org.allbinary.game.input.event

(defclass GameKeyEventFactory (JObject)
  ((f_logUtil :initform nil)
   (f_TOUCH_BUTTON_SOURCE_ID :initform 0)
   (f_MOTION_GESTURE_SOURCE_ID :initform 0)
   (f_MAX_SOURCES :initform 0)
   (f_ARRAY :initform nil)))

(defvar GameKeyEventFactory.jcell_instance :jnone)
(defun GameKeyEventFactory.jstatic_instance ()
  (when (eq GameKeyEventFactory.jcell_instance :jnone) (setq GameKeyEventFactory.jcell_instance nil) (setq GameKeyEventFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GameKeyEventFactory.jcell_instance)
(defun GameKeyEventFactory.jset_instance (value) (setq GameKeyEventFactory.jcell_instance value))
(gv-define-simple-setter GameKeyEventFactory.jstatic_instance GameKeyEventFactory.jset_instance)

    
(defun GameKeyEventFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (GameKeyEventFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GameKeyEventFactory.jstatic_instance) (GameKeyEventFactory.jnew_0))))
        (cl-return-from jreturn (GameKeyEventFactory.jstatic_instance)))))

    
(defun GameKeyEventFactory.jnew_0 ()
  (let ((this (make-instance 'GameKeyEventFactory)))
    (GameKeyEventFactory.jinit_0 this)
    this))

(defun GameKeyEventFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_TOUCH_BUTTON_SOURCE_ID) 2)
    (setf (slot-value this 'f_MOTION_GESTURE_SOURCE_ID) 3)
    (setf (slot-value this 'f_MAX_SOURCES) 4)
    (setf (slot-value this 'f_ARRAY) (JR.newArray nil (JR.lexicalField this 'f_MAX_SOURCES) (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this GameKeyEventFactory))
  (let (l_nullUtil l_size l_index2 l_index)
    (cl-block jreturn
        (setf l_nullUtil (NullUtil.jm_getInstance_0))
        (setf l_size (slot-value (InputFactory.jm_getInstance_0) 'f_MAX))
        (progn
            (setf l_index (JR.lexicalField this 'f_MAX_SOURCES))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (progn
                (setf l_index2 l_size)
                (cl-block jbreak (while (>= (setf l_index2 (JR.i32 (- l_index2 1))) 0)
                    (cl-block jcontinue
                (setf (aref (aref (JR.lexicalField this 'f_ARRAY) l_index) l_index2) (GameKeyEvent.jm_createEvent_3 (slot-value l_nullUtil 'f_NULL_OBJECT) l_index l_index2)))))))))))))

    
(unless (fboundp 'jm_getInstanceForKey_2) (cl-defgeneric jm_getInstanceForKey_2 (this p1 p2)))
(cl-defmethod jm_getInstanceForKey_2 ((this GameKeyEventFactory) l_anyType l_key)
  (let (l_gameKeyEvent)
    (cl-block jreturn
        (setf l_gameKeyEvent (aref (aref (JR.lexicalField this 'f_ARRAY) (jm_getSourceId_0 l_anyType)) l_key))
        (cl-return-from jreturn l_gameKeyEvent))))

    
(unless (fboundp 'jm_getInstanceForInput_2) (cl-defgeneric jm_getInstanceForInput_2 (this p1 p2)))
(cl-defmethod jm_getInstanceForInput_2 ((this GameKeyEventFactory) l_anyType l_input)
  (let (l_gameKeyEvent)
    (cl-block jreturn
        (setf l_gameKeyEvent (aref (aref (JR.lexicalField this 'f_ARRAY) (jm_getSourceId_0 l_anyType)) (jm_getId_0 l_input)))
        (cl-return-from jreturn l_gameKeyEvent))))


(JR.classPackage "GameKeyEventFactory" "org.allbinary.game.input.event")

