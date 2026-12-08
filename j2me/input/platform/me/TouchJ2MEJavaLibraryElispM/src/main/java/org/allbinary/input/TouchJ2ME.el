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
;;;; package org.allbinary.input

;TouchJ2ME
(defclass TouchJ2ME (JObject)
  ((f_logUtil :initform nil)
   (f_DEVICE_ID :initform 0)
   (f_motionRecognizer :initform nil)))

    
(defun TouchJ2ME.jnew_0 ()
  (let ((this (make-instance 'TouchJ2ME)))
    (TouchJ2ME.jinit_0 this)
    this))

(defun TouchJ2ME.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_DEVICE_ID) 0)
    (setf (slot-value this 'f_motionRecognizer) (AllMotionRecognizer.jnew_0))
  (let (l_motionGesturesHandler)
    (cl-block jreturn
        (setf l_motionGesturesHandler (jm_getMotionGesturesHandler_0 (jm_getMotionGestureRecognizer_0 (JR.lexicalField this 'f_motionRecognizer))))
        (jm_addListenerInterface_1 l_motionGesturesHandler (GameMotionGestureListener.jnew_1 (MotionGestureReceiveInterfaceFactory.jm_getInstance_0)))))
  this)

    
(unless (fboundp 'jm_pointerDragged_2) (cl-defgeneric jm_pointerDragged_2 (this p1 p2)))
(cl-defmethod jm_pointerDragged_2 ((this TouchJ2ME) l_x l_y)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_processDraggedMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) l_x l_y (JR.lexicalField this 'f_DEVICE_ID) 0)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "pointerDragged" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_pointerPressed_2) (cl-defgeneric jm_pointerPressed_2 (this p1 p2)))
(cl-defmethod jm_pointerPressed_2 ((this TouchJ2ME) l_x l_y)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_processStartMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) l_x l_y (JR.lexicalField this 'f_DEVICE_ID) 0)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "pointerPressed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_pointerReleased_2) (cl-defgeneric jm_pointerReleased_2 (this p1 p2)))
(cl-defmethod jm_pointerReleased_2 ((this TouchJ2ME) l_x l_y)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_processEndMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) l_x l_y (JR.lexicalField this 'f_DEVICE_ID) 0)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "pointerReleased" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "TouchJ2ME" "org.allbinary.input")

