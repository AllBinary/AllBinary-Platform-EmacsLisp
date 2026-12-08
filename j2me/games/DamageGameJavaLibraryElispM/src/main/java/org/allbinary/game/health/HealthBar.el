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

(defclass HealthBar (Paintable)
  ((f_animationInterface :initform nil)
   (f_healthInterface :initform nil)
   (f_allbinaryLayer :initform nil)))

(JR.registerInterfaces (quote HealthBar) (quote (HealthListenerInterface )))

    
(defun HealthBar.jnew_4 (l_layerInterface l_healthInterface l_animationInterface l_direction)
  (let ((this (make-instance 'HealthBar)))
    (HealthBar.jinit_4 this l_layerInterface l_healthInterface l_animationInterface l_direction)
    this))

(defun HealthBar.jinit_4 (this l_layerInterface l_healthInterface l_animationInterface l_direction)
  (JR.superInit "Paintable" 0 this)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allbinaryLayer) l_layerInterface)
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface)
        (setf (JR.lexicalField this 'f_healthInterface) l_healthInterface)
        (jm_addListener_1 (JR.lexicalField this 'f_healthInterface) this)
        (jm_onHealthChange_0 this)))
  this)

    
(unless (fboundp 'jm_onHealthChange_0) (cl-defgeneric jm_onHealthChange_0 (this)))
(cl-defmethod jm_onHealthChange_0 ((this HealthBar))
  (let ()
    (cl-block jreturn
        (jm_onHealthChange_1 (JR.lexicalField this 'f_animationInterface) (JR.idiv (JR.i32 (* (jm_getHealth_0 (JR.lexicalField this 'f_healthInterface)) (jm_getWidth_0 (JR.lexicalField this 'f_allbinaryLayer)))) (jm_getMaxHealth_0 (JR.lexicalField this 'f_healthInterface)))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this HealthBar) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics 0 0)))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this HealthBar) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_animationInterface) l_graphics 0 0 0)))))
(JR.inheritStatics "HealthBar" "Paintable")
(JR.inheritStatics "HealthBar" "HealthListenerInterface")


(JR.classPackage "HealthBar" "org.allbinary.game.health")

