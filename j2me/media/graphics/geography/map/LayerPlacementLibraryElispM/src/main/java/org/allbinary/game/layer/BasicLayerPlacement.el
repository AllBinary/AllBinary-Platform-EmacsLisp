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

(defclass BasicLayerPlacement (JObject)
  ((f_layerType :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)))

    
(defun BasicLayerPlacement.jnew_3 (l_layerType l_width l_height)
  (let ((this (make-instance 'BasicLayerPlacement)))
    (BasicLayerPlacement.jinit_3 this l_layerType l_width l_height)
    this))

(defun BasicLayerPlacement.jinit_3 (this l_layerType l_width l_height)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_layerType) l_layerType)
        (setf (JR.lexicalField this 'f_width) l_width)
        (setf (JR.lexicalField this 'f_height) l_height)))
  this)

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this BasicLayerPlacement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_width)))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this BasicLayerPlacement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_height)))))

    
(unless (fboundp 'jm_getLayerType_0) (cl-defgeneric jm_getLayerType_0 (this)))
(cl-defmethod jm_getLayerType_0 ((this BasicLayerPlacement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_layerType)))))

    
(unless (fboundp 'jm_setLayerType_1) (cl-defgeneric jm_setLayerType_1 (this p1)))
(cl-defmethod jm_setLayerType_1 ((this BasicLayerPlacement) l_layerType)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_layerType) l_layerType))))


(JR.classPackage "BasicLayerPlacement" "org.allbinary.game.layer")

