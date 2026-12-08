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

(defclass RelativeLayerRelationship (RelativeRelationship)
  ((f_layer :initform nil)))

    
(defun RelativeLayerRelationship.jnew_3 (l_layer l_point l_typesAllowedList)
  (let ((this (make-instance 'RelativeLayerRelationship)))
    (RelativeLayerRelationship.jinit_3 this l_layer l_point l_typesAllowedList)
    this))

(defun RelativeLayerRelationship.jinit_3 (this l_layer l_point l_typesAllowedList)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RelativeRelationship" 2 this l_point l_typesAllowedList)
    (setf (slot-value this 'f_layer) (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)) nil)
        (setf (JR.lexicalField this 'f_layer) l_layer)))
  this)

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this RelativeLayerRelationship))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (jm_getXP_0 (JR.lexicalField this 'f_layer)) (JR.superCall (quote RelativeRelationship) (function jm_getX_0) this)))))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this RelativeLayerRelationship))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (jm_getYP_0 (JR.lexicalField this 'f_layer)) (JR.superCall (quote RelativeRelationship) (function jm_getY_0) this)))))))

    
(unless (fboundp 'jm_getZ_0) (cl-defgeneric jm_getZ_0 (this)))
(cl-defmethod jm_getZ_0 ((this RelativeLayerRelationship))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (jm_getZP_0 (JR.lexicalField this 'f_layer)) (JR.superCall (quote RelativeRelationship) (function jm_getZ_0) this)))))))
(JR.inheritStatics "RelativeLayerRelationship" "RelativeRelationship")


(JR.classPackage "RelativeLayerRelationship" "org.allbinary.layer.relationship")

