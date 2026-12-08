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
;;;; package org.allbinary.input.automation.module.game.skill

(defclass GameSkillPropertyInterface (JObject)
  ())

(defun GameSkillPropertyInterface.jnew_0 ()
  (let ((this (make-instance 'GameSkillPropertyInterface)))
    (GameSkillPropertyInterface.jinit_0 this)
    this))

(defun GameSkillPropertyInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GameSkillPropertyInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this GameSkillPropertyInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getValue")))


(JR.classPackage "GameSkillPropertyInterface" "org.allbinary.input.automation.module.game.skill")

