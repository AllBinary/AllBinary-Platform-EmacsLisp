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

(defclass CancelTouchButtonInputFactory (JObject)
  ((f_cancelInputArray :initform nil)))

(defvar CancelTouchButtonInputFactory.jcell_instance :jnone)
(defun CancelTouchButtonInputFactory.jstatic_instance ()
  (when (eq CancelTouchButtonInputFactory.jcell_instance :jnone) (setq CancelTouchButtonInputFactory.jcell_instance nil) (setq CancelTouchButtonInputFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  CancelTouchButtonInputFactory.jcell_instance)
(defun CancelTouchButtonInputFactory.jset_instance (value) (setq CancelTouchButtonInputFactory.jcell_instance value))
(gv-define-simple-setter CancelTouchButtonInputFactory.jstatic_instance CancelTouchButtonInputFactory.jset_instance)

    
(defun CancelTouchButtonInputFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (CancelTouchButtonInputFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (CancelTouchButtonInputFactory.jstatic_instance) (CancelTouchButtonInputFactory.jnew_0))))
        (cl-return-from jreturn (CancelTouchButtonInputFactory.jstatic_instance)))))

    
(defun CancelTouchButtonInputFactory.jnew_0 ()
  (let ((this (make-instance 'CancelTouchButtonInputFactory)))
    (CancelTouchButtonInputFactory.jinit_0 this)
    this))

(defun CancelTouchButtonInputFactory.jinit_0 (this)
    (setf (slot-value this 'f_cancelInputArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
  (let (l_basicTouchInputFactory l_index)
    (cl-block jreturn
        (setf l_basicTouchInputFactory (BasicTouchInputFactory.jm_getInstance_0))
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_cancelInputArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_cancelInputArray) l_index) (slot-value l_basicTouchInputFactory 'f_NONE)))
                (setf l_index (JR.i32 (- l_index 1))))))
        (setf (aref (JR.lexicalField this 'f_cancelInputArray) (jm_getSourceId_0 (slot-value l_basicTouchInputFactory 'f_UP))) (slot-value l_basicTouchInputFactory 'f_DOWN))
        (setf (aref (JR.lexicalField this 'f_cancelInputArray) (jm_getSourceId_0 (slot-value l_basicTouchInputFactory 'f_DOWN))) (slot-value l_basicTouchInputFactory 'f_UP))
        (setf (aref (JR.lexicalField this 'f_cancelInputArray) (jm_getSourceId_0 (slot-value l_basicTouchInputFactory 'f_LEFT))) (slot-value l_basicTouchInputFactory 'f_RIGHT))
        (setf (aref (JR.lexicalField this 'f_cancelInputArray) (jm_getSourceId_0 (slot-value l_basicTouchInputFactory 'f_RIGHT))) (slot-value l_basicTouchInputFactory 'f_LEFT))))
  this)

    
(unless (fboundp 'jm_getCancel_1) (cl-defgeneric jm_getCancel_1 (this p1)))
(cl-defmethod jm_getCancel_1 ((this CancelTouchButtonInputFactory) l_touchButtonInput)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_cancelInputArray) (jm_getSourceId_0 l_touchButtonInput))))))


(JR.classPackage "CancelTouchButtonInputFactory" "org.allbinary.input.motion.button")

