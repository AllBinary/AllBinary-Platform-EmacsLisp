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

(defclass BaseTouchInput (JObject)
  ((f_commonStrings :initform nil)
   (f_basicArrayListUtil :initform nil)))

    
(defun BaseTouchInput.jnew_0 ()
  (let ((this (make-instance 'BaseTouchInput)))
    (BaseTouchInput.jinit_0 this)
    this))

(defun BaseTouchInput.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getList_0) (cl-defgeneric jm_getList_0 (this)))
(cl-defmethod jm_getList_0 ((this BaseTouchInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BaseTouchInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.className this)))))


(JR.classPackage "BaseTouchInput" "org.allbinary.input.motion.button")

