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

(defclass AllMotionRecognizer (JObject)
  ((f_id :initform 0)))

(defvar AllMotionRecognizer.jcell_index :jnone)
(defun AllMotionRecognizer.jstatic_index ()
  (when (eq AllMotionRecognizer.jcell_index :jnone) (setq AllMotionRecognizer.jcell_index 0) (setq AllMotionRecognizer.jcell_index 0))
  AllMotionRecognizer.jcell_index)
(defun AllMotionRecognizer.jset_index (value) (setq AllMotionRecognizer.jcell_index value))
(gv-define-simple-setter AllMotionRecognizer.jstatic_index AllMotionRecognizer.jset_index)

    
(defun AllMotionRecognizer.jnew_0 ()
  (let ((this (make-instance 'AllMotionRecognizer)))
    (AllMotionRecognizer.jinit_0 this)
    this))

(defun AllMotionRecognizer.jinit_0 (this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (prog1 (AllMotionRecognizer.jstatic_index) (setf (AllMotionRecognizer.jstatic_index) (JR.i32 (+ (AllMotionRecognizer.jstatic_index) 1)))))))
  this)

    
(unless (fboundp 'jm_processStartMotionEvent_4) (cl-defgeneric jm_processStartMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processStartMotionEvent_4 ((this AllMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processEndMotionEvent_4) (cl-defgeneric jm_processEndMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processEndMotionEvent_4 ((this AllMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processDraggedMotionEvent_4) (cl-defgeneric jm_processDraggedMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processDraggedMotionEvent_4 ((this AllMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processMovedMotionEvent_4) (cl-defgeneric jm_processMovedMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processMovedMotionEvent_4 ((this AllMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processScrolledMotionEvent_4) (cl-defgeneric jm_processScrolledMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processScrolledMotionEvent_4 ((this AllMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this AllMotionRecognizer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))


(JR.classPackage "AllMotionRecognizer" "org.allbinary.input.motion")

