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

(defclass IndexedAnimationInterface (JObject)
  ())

(JR.registerInterfaces (quote IndexedAnimationInterface) (quote (SequentialAnimationInterface )))

(defun IndexedAnimationInterface.jnew_0 ()
  (let ((this (make-instance 'IndexedAnimationInterface)))
    (IndexedAnimationInterface.jinit_0 this)
    this))

(defun IndexedAnimationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this IndexedAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "reset")))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this IndexedAnimationInterface) l_index)
  (JR.throw (JR.newException "AbstractMethodError" "setFrame")))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this IndexedAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFrame")))
(JR.inheritStatics "IndexedAnimationInterface" "SequentialAnimationInterface")


(JR.classPackage "IndexedAnimationInterface" "org.allbinary.animation")

