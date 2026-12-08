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
;;;; package org.allbinary.animation.compound

(defclass CompoundAnimationInterface (JObject)
  ())

(JR.registerInterfaces (quote CompoundAnimationInterface) (quote (AnimationInterface )))

(defun CompoundAnimationInterface.jnew_0 ()
  (let ((this (make-instance 'CompoundAnimationInterface)))
    (CompoundAnimationInterface.jinit_0 this)
    this))

(defun CompoundAnimationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_nextAnimation_0) (cl-defgeneric jm_nextAnimation_0 (this)))
(cl-defmethod jm_nextAnimation_0 ((this CompoundAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "nextAnimation")))

    
(unless (fboundp 'jm_previousAnimation_0) (cl-defgeneric jm_previousAnimation_0 (this)))
(cl-defmethod jm_previousAnimation_0 ((this CompoundAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "previousAnimation")))

    
(unless (fboundp 'jm_setAnimation_1) (cl-defgeneric jm_setAnimation_1 (this p1)))
(cl-defmethod jm_setAnimation_1 ((this CompoundAnimationInterface) l_index)
  (JR.throw (JR.newException "AbstractMethodError" "setAnimation")))

    
(unless (fboundp 'jm_getCurrentAnimation_0) (cl-defgeneric jm_getCurrentAnimation_0 (this)))
(cl-defmethod jm_getCurrentAnimation_0 ((this CompoundAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCurrentAnimation")))
(JR.inheritStatics "CompoundAnimationInterface" "AnimationInterface")


(JR.classPackage "CompoundAnimationInterface" "org.allbinary.animation.compound")

