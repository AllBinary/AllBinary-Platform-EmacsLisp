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
;;;; package org.allbinary.game.resource

(defclass RectangleResourceFactoryInterface (JObject)
  ())

(defun RectangleResourceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'RectangleResourceFactoryInterface)))
    (RectangleResourceFactoryInterface.jinit_0 this)
    this))

(defun RectangleResourceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getRectangle_1) (cl-defgeneric jm_getRectangle_1 (this p1)))
(cl-defmethod jm_getRectangle_1 ((this RectangleResourceFactoryInterface) l_resource)
  (JR.throw (JR.newException "AbstractMethodError" "getRectangle")))

    
(unless (fboundp 'jm_getRectangleArrayOfArrays_1) (cl-defgeneric jm_getRectangleArrayOfArrays_1 (this p1)))
(cl-defmethod jm_getRectangleArrayOfArrays_1 ((this RectangleResourceFactoryInterface) l_resource)
  (JR.throw (JR.newException "AbstractMethodError" "getRectangleArrayOfArrays")))


(JR.classPackage "RectangleResourceFactoryInterface" "org.allbinary.game.resource")

