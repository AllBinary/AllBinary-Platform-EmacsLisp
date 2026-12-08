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
;;;; package org.allbinary.input.motion.touch.action

(defclass ReleaseTouchInputToGameKeyEventAction (GameKeyCompleteMotionGestureInputEvent)
  ((f_NONE :initform nil)))

(defvar ReleaseTouchInputToGameKeyEventAction.jcell_instance :jnone)
(defun ReleaseTouchInputToGameKeyEventAction.jstatic_instance ()
  (when (eq ReleaseTouchInputToGameKeyEventAction.jcell_instance :jnone) (setq ReleaseTouchInputToGameKeyEventAction.jcell_instance nil) (setq ReleaseTouchInputToGameKeyEventAction.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  ReleaseTouchInputToGameKeyEventAction.jcell_instance)
(defun ReleaseTouchInputToGameKeyEventAction.jset_instance (value) (setq ReleaseTouchInputToGameKeyEventAction.jcell_instance value))
(gv-define-simple-setter ReleaseTouchInputToGameKeyEventAction.jstatic_instance ReleaseTouchInputToGameKeyEventAction.jset_instance)

    
(defun ReleaseTouchInputToGameKeyEventAction.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (ReleaseTouchInputToGameKeyEventAction.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (ReleaseTouchInputToGameKeyEventAction.jstatic_instance) (ReleaseTouchInputToGameKeyEventAction.jnew_0))))
        (cl-return-from jreturn (ReleaseTouchInputToGameKeyEventAction.jstatic_instance)))))

    
(defun ReleaseTouchInputToGameKeyEventAction.jnew_0 ()
  (let ((this (make-instance 'ReleaseTouchInputToGameKeyEventAction)))
    (ReleaseTouchInputToGameKeyEventAction.jinit_0 this)
    this))

(defun ReleaseTouchInputToGameKeyEventAction.jinit_0 (this)
  (let (l_commonStrings)
    (cl-block jreturn
        (progn (JR.superInit "GameKeyCompleteMotionGestureInputEvent" 3 this "Release Action" (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_RELEASED) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0))))
    (setf (slot-value this 'f_NONE) (slot-value (GameKeyFactory.jm_getInstance_0) 'f_NONE)) nil)
        (condition-case jcaught (progn
            (jm_setGameKey_1 this (JR.lexicalField this 'f_NONE))
            (jm_setGameKeyEvent_1 this (jm_getInstanceForInput_2 (GameKeyEventFactory.jm_getInstance_0) this (JR.lexicalField this 'f_NONE)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this ReleaseTouchInputToGameKeyEventAction))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "ReleaseTouchInputToGameKeyEventAction" "GameKeyCompleteMotionGestureInputEvent")


(JR.classPackage "ReleaseTouchInputToGameKeyEventAction" "org.allbinary.input.motion.touch.action")

