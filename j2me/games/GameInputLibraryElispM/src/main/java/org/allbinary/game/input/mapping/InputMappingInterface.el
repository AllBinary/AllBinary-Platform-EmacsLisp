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
;;;; package org.allbinary.game.input.mapping

(defclass InputMappingInterface (JObject)
  ())

(defun InputMappingInterface.jnew_0 ()
  (let ((this (make-instance 'InputMappingInterface)))
    (InputMappingInterface.jinit_0 this)
    this))

(defun InputMappingInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_processInputMapping_2) (cl-defgeneric jm_processInputMapping_2 (this p1 p2)))
(cl-defmethod jm_processInputMapping_2 ((this InputMappingInterface) l_gameKey l_input)
  (JR.throw (JR.newException "AbstractMethodError" "processInputMapping")))


(JR.classPackage "InputMappingInterface" "org.allbinary.game.input.mapping")

