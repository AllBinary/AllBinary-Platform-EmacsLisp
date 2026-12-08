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
;;;; package org.allbinary.animation

(defclass SequenceInterface (JObject)
  ())

(defun SequenceInterface.jnew_0 ()
  (let ((this (make-instance 'SequenceInterface)))
    (SequenceInterface.jinit_0 this)
    this))

(defun SequenceInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this SequenceInterface) l_sequence)
  (JR.throw (JR.newException "AbstractMethodError" "setSequence")))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this SequenceInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSequence")))


(JR.classPackage "SequenceInterface" "org.allbinary.animation")

