;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass SpriteFactoryInterface (JObject)
  ())

(defun SpriteFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'SpriteFactoryInterface)))
    (SpriteFactoryInterface.jinit_0 this)
    this))

(defun SpriteFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_createSprite_3) (cl-defgeneric jm_createSprite_3 (this p1 p2 p3)))
(cl-defmethod jm_createSprite_3 ((this SpriteFactoryInterface) l_image l_frameWidth l_frameHeight)
  (JR.throw (JR.newException "AbstractMethodError" "createSprite")))


(JR.classPackage "SpriteFactoryInterface" "org.allbinary.game.layer")

