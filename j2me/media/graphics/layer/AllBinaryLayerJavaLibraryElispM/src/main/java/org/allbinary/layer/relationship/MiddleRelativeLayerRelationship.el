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
;;;; package org.allbinary.layer.relationship

(defclass MiddleRelativeLayerRelationship (RelativeLayerRelationship)
  ())

    
(defun MiddleRelativeLayerRelationship.jnew_1 (l_layer)
  (let ((this (make-instance 'MiddleRelativeLayerRelationship)))
    (MiddleRelativeLayerRelationship.jinit_1 this l_layer)
    this))

(defun MiddleRelativeLayerRelationship.jinit_1 (this l_layer)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RelativeLayerRelationship" 3 this l_layer (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_getHalfWidth_0 l_layer) (jm_getHalfHeight_0 l_layer)) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))) nil)))
  this)
(JR.inheritStatics "MiddleRelativeLayerRelationship" "RelativeLayerRelationship")


(JR.classPackage "MiddleRelativeLayerRelationship" "org.allbinary.layer.relationship")

