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
;;;; package org.allbinary.layer

(defclass PositionInterface (JObject)
  ())

(defun PositionInterface.jnew_0 ()
  (let ((this (make-instance 'PositionInterface)))
    (PositionInterface.jinit_0 this)
    this))

(defun PositionInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setPosition_3) (cl-defgeneric jm_setPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_setPosition_3 ((this PositionInterface) l_x l_y l_z)
  (JR.throw (JR.newException "AbstractMethodError" "setPosition")))


(JR.classPackage "PositionInterface" "org.allbinary.layer")

