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

(defclass Aggression (JObject)
  ((f_ram :initform nil)
   (f_projectile :initform nil)
   (f_drops :initform nil)))

    
(defun Aggression.jnew_3 (l_ram l_projectile l_drops)
  (let ((this (make-instance 'Aggression)))
    (Aggression.jinit_3 this l_ram l_projectile l_drops)
    this))

(defun Aggression.jinit_3 (this l_ram l_projectile l_drops)
    (setf (slot-value this 'f_ram) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0))
    (setf (slot-value this 'f_projectile) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0))
    (setf (slot-value this 'f_drops) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0))
  (let ()
    (cl-block jreturn
        (jm_setRam_1 this l_ram)
        (jm_setProjectile_1 this l_projectile)
        (jm_setDrops_1 this l_drops)))
  this)

    
(unless (fboundp 'jm_getRam_0) (cl-defgeneric jm_getRam_0 (this)))
(cl-defmethod jm_getRam_0 ((this Aggression))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ram)))))

    
(unless (fboundp 'jm_setRam_1) (cl-defgeneric jm_setRam_1 (this p1)))
(cl-defmethod jm_setRam_1 ((this Aggression) l_ram)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ram) l_ram))))

    
(unless (fboundp 'jm_getProjectile_0) (cl-defgeneric jm_getProjectile_0 (this)))
(cl-defmethod jm_getProjectile_0 ((this Aggression))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_projectile)))))

    
(unless (fboundp 'jm_setProjectile_1) (cl-defgeneric jm_setProjectile_1 (this p1)))
(cl-defmethod jm_setProjectile_1 ((this Aggression) l_projectile)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_projectile) l_projectile))))

    
(unless (fboundp 'jm_getDrops_0) (cl-defgeneric jm_getDrops_0 (this)))
(cl-defmethod jm_getDrops_0 ((this Aggression))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_drops)))))

    
(unless (fboundp 'jm_setDrops_1) (cl-defgeneric jm_setDrops_1 (this p1)))
(cl-defmethod jm_setDrops_1 ((this Aggression) l_drops)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_drops) l_drops))))


(JR.classPackage "Aggression" "org.allbinary.game.layer")

