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
;;;; package org.allbinary.game.ag.layer.pickup.points

(defclass PointsLayerFactory (JObject)
  ((f_points :initform 0)))

(JR.registerInterfaces (quote PointsLayerFactory) (quote (AllBinaryLayerFactoryInterface )))

    
(defun PointsLayerFactory.jnew_1 (l_points)
  (let ((this (make-instance 'PointsLayerFactory)))
    (PointsLayerFactory.jinit_1 this l_points)
    this))

(defun PointsLayerFactory.jinit_1 (this l_points)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_points) l_points)))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this PointsLayerFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PointsLayer.jnew_1 (JR.lexicalField this 'f_points))))))
(JR.inheritStatics "PointsLayerFactory" "AllBinaryLayerFactoryInterface")


(JR.classPackage "PointsLayerFactory" "org.allbinary.game.ag.layer.pickup.points")

