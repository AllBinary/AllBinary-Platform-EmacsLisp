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
;;;; package org.allbinary.input.motion

(defclass CompleteMotionGestureInputToGameMotionGestureInput (JObject)
  ((f_logUtil :initform nil)))

(defvar CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance :jnone)
(defun CompleteMotionGestureInputToGameMotionGestureInput.jstatic_instance ()
  (when (eq CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance :jnone) (setq CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance nil) (setq CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance (CompleteMotionGestureInputToGameMotionGestureInput.jnew_0)))
  CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance)
(defun CompleteMotionGestureInputToGameMotionGestureInput.jset_instance (value) (setq CompleteMotionGestureInputToGameMotionGestureInput.jcell_instance value))
(gv-define-simple-setter CompleteMotionGestureInputToGameMotionGestureInput.jstatic_instance CompleteMotionGestureInputToGameMotionGestureInput.jset_instance)

(defun CompleteMotionGestureInputToGameMotionGestureInput.jnew_0 ()
  (let ((this (make-instance 'CompleteMotionGestureInputToGameMotionGestureInput)))
    (CompleteMotionGestureInputToGameMotionGestureInput.jinit_0 this)
    this))

(defun CompleteMotionGestureInputToGameMotionGestureInput.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun CompleteMotionGestureInputToGameMotionGestureInput.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CompleteMotionGestureInputToGameMotionGestureInput.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this CompleteMotionGestureInputToGameMotionGestureInput))
  (let (l_commonStrings l_motionGestureConfiguration l_touchMotionGestureFactory l_list)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (PreLogUtil.jm_put_3 "Compound Motion Gestures" this (slot-value l_commonStrings 'f_INIT))
            (setf l_motionGestureConfiguration (MotionGestureConfigurationFactory.jm_getInstance_0))
            (setf l_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0))
            (setf l_list (BasicArrayListD.jnew_0))
            (jm_add_1 l_list (slot-value l_touchMotionGestureFactory 'f_DIAGONAL_DOWN_LEFT))
            (jm_addMotionGestureAction_2 l_motionGestureConfiguration l_list (DiagonalDownLeftTouchInputToGameKeyEventAction.jm_getInstance_0))
            (setf l_list (BasicArrayListD.jnew_0))
            (jm_add_1 l_list (slot-value l_touchMotionGestureFactory 'f_DIAGONAL_DOWN_RIGHT))
            (jm_addMotionGestureAction_2 l_motionGestureConfiguration l_list (DiagonalDownRightTouchInputToGameKeyEventAction.jm_getInstance_0))
            (setf l_list (BasicArrayListD.jnew_0))
            (jm_add_1 l_list (slot-value l_touchMotionGestureFactory 'f_DIAGONAL_UP_LEFT))
            (jm_addMotionGestureAction_2 l_motionGestureConfiguration l_list (DiagonalUpLeftTouchInputToGameKeyEventAction.jm_getInstance_0))
            (setf l_list (BasicArrayListD.jnew_0))
            (jm_add_1 l_list (slot-value l_touchMotionGestureFactory 'f_DIAGONAL_UP_RIGHT))
            (jm_addMotionGestureAction_2 l_motionGestureConfiguration l_list (DiagonalUpRightTouchInputToGameKeyEventAction.jm_getInstance_0))
            (setf l_list (BasicArrayListD.jnew_0))
            (jm_add_1 l_list (slot-value l_touchMotionGestureFactory 'f_LEFT))
            (jm_addMotionGestureAction_2 l_motionGestureConfiguration l_list (LeftTouchInputToGameKeyEventAction.jm_getInstance_0))
            (setf l_list (BasicArrayListD.jnew_0))
            (jm_add_1 l_list (slot-value l_touchMotionGestureFactory 'f_RIGHT))
            (jm_addMotionGestureAction_2 l_motionGestureConfiguration l_list (RightTouchInputToGameKeyEventAction.jm_getInstance_0))
            (setf l_list (BasicArrayListD.jnew_0))
            (jm_add_1 l_list (slot-value l_touchMotionGestureFactory 'f_DOWN))
            (jm_addMotionGestureAction_2 l_motionGestureConfiguration l_list (DownTouchInputToGameKeyEventAction.jm_getInstance_0))
            (setf l_list (BasicArrayListD.jnew_0))
            (jm_add_1 l_list (slot-value l_touchMotionGestureFactory 'f_UP))
            (jm_addMotionGestureAction_2 l_motionGestureConfiguration l_list (UpTouchInputToGameKeyEventAction.jm_getInstance_0))
            (setf l_list (BasicArrayListD.jnew_0))
            (jm_add_1 l_list (slot-value l_touchMotionGestureFactory 'f_RELEASED))
            (jm_addMotionGestureAction_2 l_motionGestureConfiguration l_list (ReleaseTouchInputToGameKeyEventAction.jm_getInstance_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "CompleteMotionGestureInputToGameMotionGestureInput" "org.allbinary.input.motion")

