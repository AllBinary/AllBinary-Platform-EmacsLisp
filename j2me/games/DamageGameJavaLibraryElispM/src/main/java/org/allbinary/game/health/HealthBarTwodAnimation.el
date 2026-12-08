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
;;;; package org.allbinary.game.health

(defclass HealthBarTwodAnimation (HealthBarAnimation)
  ())

    
(defun HealthBarTwodAnimation.jnew_2 (l_layerInterface l_location)
  (let ((this (make-instance 'HealthBarTwodAnimation)))
    (HealthBarTwodAnimation.jinit_2 this l_layerInterface l_location)
    this))

(defun HealthBarTwodAnimation.jinit_2 (this l_layerInterface l_location)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HealthBarAnimation" 2 this l_layerInterface l_location) nil)))
  this)

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this HealthBarTwodAnimation) l_graphics l_x l_y)
  (let (l_ax)
    (cl-block jreturn
        (setf l_ax (jm_getX_0 (jm_getViewPosition_0 (JR.lexicalField this 'f_allbinaryLayer))))
        (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (JR.lexicalField this 'f_basicColor) (JR.lexicalField this 'f_colorP))
        (jm_fillRect_4 l_graphics l_ax (JR.i32 (- (jm_getY_0 this) 1)) (JR.lexicalField this 'f_x2) (JR.lexicalField this 'f_thickness)))))
(JR.inheritStatics "HealthBarTwodAnimation" "HealthBarAnimation")


(JR.classPackage "HealthBarTwodAnimation" "org.allbinary.game.health")

