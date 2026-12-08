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
;;;; package org.allbinary.bounds

(defclass TopULayerBounds (LayerBounds)
  ())

    
(defun TopULayerBounds.jnew_1 (l_rectangle)
  (let ((this (make-instance 'TopULayerBounds)))
    (TopULayerBounds.jinit_1 this l_rectangle)
    this))

(defun TopULayerBounds.jinit_1 (this l_rectangle)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "LayerBounds" 1 this l_rectangle) nil)))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this TopULayerBounds) l_boundsVisitorInterface)
  (let ()
    (cl-block jreturn
        (if (> (jm_getX_0 l_boundsVisitorInterface) (jm_getMaxX_0 (JR.lexicalField this 'f_rectangle)))
            (progn
            (jm_maxX_0 l_boundsVisitorInterface)))
        (if (< (jm_getX_0 l_boundsVisitorInterface) (jm_getX_0 (jm_getPoint_0 (JR.lexicalField this 'f_rectangle))))
            (progn
            (jm_minX_0 l_boundsVisitorInterface)))
        (if (< (jm_getY_0 l_boundsVisitorInterface) (jm_getY_0 (jm_getPoint_0 (JR.lexicalField this 'f_rectangle))))
            (progn
            (jm_minY_0 l_boundsVisitorInterface))))))
(JR.inheritStatics "TopULayerBounds" "LayerBounds")


(JR.classPackage "TopULayerBounds" "org.allbinary.bounds")

