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
;;;; package org.allbinary.game.layer

(defclass LayerPlacementType (JObject)
  ((f_type :initform 0)))

    
(defun LayerPlacementType.jnew_1 (l_type)
  (let ((this (make-instance 'LayerPlacementType)))
    (LayerPlacementType.jinit_1 this l_type)
    this))

(defun LayerPlacementType.jinit_1 (this l_type)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_type) l_type)))
  this)

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this LayerPlacementType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_type)))))

    
(unless (fboundp 'jm_setType_1) (cl-defgeneric jm_setType_1 (this p1)))
(cl-defmethod jm_setType_1 ((this LayerPlacementType) l_type)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_type) l_type))))


(JR.classPackage "LayerPlacementType" "org.allbinary.game.layer")

