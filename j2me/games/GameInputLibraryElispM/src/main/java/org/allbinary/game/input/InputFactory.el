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
;;;; package org.allbinary.game.input

(defclass InputFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_KEY_CODE_LABEL :initform nil)
   (f_DEVICE_ID_LABEL :initform nil)
   (f_MAX :initform 0)
   (f_inputIntegerArray :initform nil)
   (f_NO_INPUT :initform nil)))

(defvar InputFactory.jcell_instance :jnone)
(defun InputFactory.jstatic_instance ()
  (when (eq InputFactory.jcell_instance :jnone) (setq InputFactory.jcell_instance nil) (setq InputFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  InputFactory.jcell_instance)
(defun InputFactory.jset_instance (value) (setq InputFactory.jcell_instance value))
(gv-define-simple-setter InputFactory.jstatic_instance InputFactory.jset_instance)

    
(defun InputFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (InputFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (InputFactory.jstatic_instance) (InputFactory.jnew_0))))
        (cl-return-from jreturn (InputFactory.jstatic_instance)))))

    
(defun InputFactory.jnew_0 ()
  (let ((this (make-instance 'InputFactory)))
    (InputFactory.jinit_0 this)
    this))

(defun InputFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_KEY_CODE_LABEL) "KeyCode: ")
    (setf (slot-value this 'f_DEVICE_ID_LABEL) "DeviceId: ")
    (setf (slot-value this 'f_MAX) (jm_getMin_0 (SmallIntegerSingletonFactory.jm_getInstance_0)))
    (setf (slot-value this 'f_inputIntegerArray) (JR.newArray nil (JR.lexicalField this 'f_MAX)))
    (setf (slot-value this 'f_NO_INPUT) (Input.jnew_2 0 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UNKNOWN)))
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (length (JR.lexicalField this 'f_inputIntegerArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_inputIntegerArray) l_index) (JR.lexicalField this 'f_NO_INPUT)))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this InputFactory) l_id l_input)
  (let ()
    (cl-block jreturn
        (setf (aref (JR.lexicalField this 'f_inputIntegerArray) l_id) l_input))))

    
(unless (fboundp 'jm_getInstanceById_1) (cl-defgeneric jm_getInstanceById_1 (this p1)))
(cl-defmethod jm_getInstanceById_1 ((this InputFactory) l_id)
  (let ()
    (cl-block jreturn
        (if (< l_id 0)
            (progn
            (setf l_id (JR.i32 (- l_id)))))
        (if (> l_id (length (JR.lexicalField this 'f_inputIntegerArray)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Warning id: ") l_id)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))
            (cl-return-from jreturn (JR.lexicalField this 'f_NO_INPUT))))
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_inputIntegerArray) l_id)))))


(JR.classPackage "InputFactory" "org.allbinary.game.input")

