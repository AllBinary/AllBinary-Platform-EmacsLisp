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
;;;; package org.allbinary.game.input

(defclass KeyInterface (JObject)
  ())

(defun KeyInterface.jnew_0 ()
  (let ((this (make-instance 'KeyInterface)))
    (KeyInterface.jinit_0 this)
    this))

(defun KeyInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this KeyInterface) l_keyCode)
  (JR.throw (JR.newException "AbstractMethodError" "keyPressed")))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this KeyInterface) l_keyCode)
  (JR.throw (JR.newException "AbstractMethodError" "keyReleased")))

    
(unless (fboundp 'jm_keyPressedByDevice_2) (cl-defgeneric jm_keyPressedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyPressedByDevice_2 ((this KeyInterface) l_keyCode l_deviceId)
  (JR.throw (JR.newException "AbstractMethodError" "keyPressedByDevice")))

    
(unless (fboundp 'jm_keyReleasedByDevice_2) (cl-defgeneric jm_keyReleasedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyReleasedByDevice_2 ((this KeyInterface) l_keyCode l_deviceId)
  (JR.throw (JR.newException "AbstractMethodError" "keyReleasedByDevice")))


(JR.classPackage "KeyInterface" "org.allbinary.game.input")

