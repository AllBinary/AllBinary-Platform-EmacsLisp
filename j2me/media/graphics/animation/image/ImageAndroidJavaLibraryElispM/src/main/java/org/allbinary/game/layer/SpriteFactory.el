;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass SpriteFactory (JObject)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote SpriteFactory) (quote (SpriteFactoryInterface )))

(defvar SpriteFactory.jcell_instance :jnone)
(defun SpriteFactory.jstatic_instance ()
  (when (eq SpriteFactory.jcell_instance :jnone) (setq SpriteFactory.jcell_instance nil) (setq SpriteFactory.jcell_instance (SpriteFactory.jnew_0)))
  SpriteFactory.jcell_instance)
(defun SpriteFactory.jset_instance (value) (setq SpriteFactory.jcell_instance value))
(gv-define-simple-setter SpriteFactory.jstatic_instance SpriteFactory.jset_instance)

(defun SpriteFactory.jnew_0 ()
  (let ((this (make-instance 'SpriteFactory)))
    (SpriteFactory.jinit_0 this)
    this))

(defun SpriteFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun SpriteFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SpriteFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_createSprite_3) (cl-defgeneric jm_createSprite_3 (this p1 p2 p3)))
(cl-defmethod jm_createSprite_3 ((this SpriteFactory) l_image l_frameWidth l_frameHeight)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Sprite.jnew_5 l_image l_frameWidth l_frameHeight (JR.idiv (jm_getWidth_0 l_image) l_frameWidth) (JR.idiv (jm_getHeight_0 l_image) l_frameHeight))))))
(JR.inheritStatics "SpriteFactory" "SpriteFactoryInterface")


(JR.classPackage "SpriteFactory" "org.allbinary.game.layer")

