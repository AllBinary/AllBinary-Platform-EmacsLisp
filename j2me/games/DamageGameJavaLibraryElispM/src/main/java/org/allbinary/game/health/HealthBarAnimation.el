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

(defclass HealthBarAnimation (Animation)
  ((f_basicColorFactory :initform nil)
   (f_x2 :initform 0)
   (f_thickness :initform 0)
   (f_location :initform 0)
   (f_allbinaryLayer :initform nil)))

    
(defun HealthBarAnimation.jnew_2 (l_layerInterface l_location)
  (let ((this (make-instance 'HealthBarAnimation)))
    (HealthBarAnimation.jinit_2 this l_layerInterface l_location)
    this))

(defun HealthBarAnimation.jinit_2 (this l_layerInterface l_location)
  (JR.superInit "Animation" 0 this)
    (setf (slot-value this 'f_basicColorFactory) (BasicColorFactory.jm_getInstance_0))
    
    
    
    
  (let (l_basicHudFactory)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allbinaryLayer) l_layerInterface)
        (setf (JR.lexicalField this 'f_location) l_location)
        (setf l_basicHudFactory (BasicHudFactory.jm_getInstance_0))
        (if (and (/= (JR.lexicalField this 'f_location) (slot-value l_basicHudFactory 'f_TOPLEFT)) (/= (JR.lexicalField this 'f_location) (slot-value l_basicHudFactory 'f_BOTTOMLEFT)))
            (progn
            (JR.throw (JR.newException "Exception" "Location Not Valid"))))
        (if (> (jm_getWidth_0 l_layerInterface) 40)
            (progn
            (setf (JR.lexicalField this 'f_thickness) 3))
            (if (> (jm_getWidth_0 l_layerInterface) 20)
            (progn
            (setf (JR.lexicalField this 'f_thickness) 2))
            (progn
            (setf (JR.lexicalField this 'f_thickness) 1))))))
  this)

    
(unless (fboundp 'jm_onHealthChange_1) (cl-defgeneric jm_onHealthChange_1 (this p1)))
(cl-defmethod jm_onHealthChange_1 ((this HealthBarAnimation) l_newX2)
  (let (l_quarter)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_x2) l_newX2)
        (setf l_quarter (ash (jm_getWidth_0 (JR.lexicalField this 'f_allbinaryLayer)) (- (logand 2 31))))
        (if (> (JR.lexicalField this 'f_x2) (JR.i32 (* l_quarter 3)))
            (progn
            (setf (JR.lexicalField this 'f_basicColor) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_GREEN))
            (setf (JR.lexicalField this 'f_colorP) (jm_intValue_0 (JR.lexicalField this 'f_basicColor))))
            (if (> (JR.lexicalField this 'f_x2) (JR.i32 (* l_quarter 2)))
            (progn
            (setf (JR.lexicalField this 'f_basicColor) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_YELLOW))
            (setf (JR.lexicalField this 'f_colorP) (jm_intValue_0 (JR.lexicalField this 'f_basicColor))))
            (if (> (JR.lexicalField this 'f_x2) l_quarter)
            (progn
            (setf (JR.lexicalField this 'f_basicColor) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_ORANGE))
            (setf (JR.lexicalField this 'f_colorP) (jm_intValue_0 (JR.lexicalField this 'f_basicColor))))
            (progn
            (setf (JR.lexicalField this 'f_basicColor) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_RED))
            (setf (JR.lexicalField this 'f_colorP) (jm_intValue_0 (JR.lexicalField this 'f_basicColor))))))))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this HealthBarAnimation))
  (let (l_basicHudFactory)
    (cl-block jreturn
        (setf l_basicHudFactory (BasicHudFactory.jm_getInstance_0))
        (if (= (JR.lexicalField this 'f_location) (slot-value l_basicHudFactory 'f_TOPLEFT))
            (progn
            (cl-return-from jreturn (JR.i32 (- (jm_getY_0 (jm_getViewPosition_0 (JR.lexicalField this 'f_allbinaryLayer))) 4))))
            (if (= (JR.lexicalField this 'f_location) (slot-value l_basicHudFactory 'f_BOTTOMLEFT))
            (progn
            (cl-return-from jreturn (JR.i32 (+ (jm_getY2_0 (jm_getViewPosition_0 (JR.lexicalField this 'f_allbinaryLayer))) 4))))))
        (cl-return-from jreturn (JR.i32 (- 1))))))
(JR.inheritStatics "HealthBarAnimation" "Animation")


(JR.classPackage "HealthBarAnimation" "org.allbinary.game.health")

