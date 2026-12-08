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
;;;; package org.allbinary.game.layer.special

(defclass SpecialGameInputProcessor (GameInputProcessor)
  ((f_collidableDestroyableDamageableLayer :initform nil)))

    
(defun SpecialGameInputProcessor.jnew_1 (l_collidableDestroyableDamageableLayer)
  (let ((this (make-instance 'SpecialGameInputProcessor)))
    (SpecialGameInputProcessor.jinit_1 this l_collidableDestroyableDamageableLayer)
    this))

(defun SpecialGameInputProcessor.jinit_1 (this l_collidableDestroyableDamageableLayer)
  (JR.superInit "GameInputProcessor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_collidableDestroyableDamageableLayer) l_collidableDestroyableDamageableLayer)))
  this)
(JR.inheritStatics "SpecialGameInputProcessor" "GameInputProcessor")


(JR.classPackage "SpecialGameInputProcessor" "org.allbinary.game.layer.special")

