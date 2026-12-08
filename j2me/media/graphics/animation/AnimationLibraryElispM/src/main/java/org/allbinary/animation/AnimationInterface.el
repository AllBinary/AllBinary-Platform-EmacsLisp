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

(defclass AnimationInterface (JObject)
  ())

(JR.registerInterfaces (quote AnimationInterface) (quote (LocationPaintableInterface )))

(defun AnimationInterface.jnew_0 ()
  (let ((this (make-instance 'AnimationInterface)))
    (AnimationInterface.jinit_0 this)
    this))

(defun AnimationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this AnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "nextFrame")))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (cl-defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintThreedXYZ_4 ((this AnimationInterface) l_graphics l_x l_y l_z)
  (JR.throw (JR.newException "AbstractMethodError" "paintThreedXYZ")))
(JR.inheritStatics "AnimationInterface" "LocationPaintableInterface")


(JR.classPackage "AnimationInterface" "org.allbinary.animation")

