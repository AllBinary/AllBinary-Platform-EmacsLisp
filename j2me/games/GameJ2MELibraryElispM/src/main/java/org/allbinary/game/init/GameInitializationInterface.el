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
;;;; package org.allbinary.game.init

(defclass GameInitializationInterface (JObject)
  ())

(defun GameInitializationInterface.jnew_0 ()
  (let ((this (make-instance 'GameInitializationInterface)))
    (GameInitializationInterface.jinit_0 this)
    this))

(defun GameInitializationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this GameInitializationInterface) l_abeClientInformation l_commandListener l_level)
  (JR.throw (JR.newException "AbstractMethodError" "init")))


(JR.classPackage "GameInitializationInterface" "org.allbinary.game.init")

