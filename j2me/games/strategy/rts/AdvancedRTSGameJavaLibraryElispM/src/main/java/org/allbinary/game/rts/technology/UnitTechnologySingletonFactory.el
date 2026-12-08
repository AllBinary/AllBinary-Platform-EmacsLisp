;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.rts.technology

(defclass UnitTechnologySingletonFactory (JObject)
  ((f_damage :initform 0)
   (f_health :initform 0)
   (f_reload :initform 0)
   (f_repair :initform 0)
   (f_speed :initform 0)))

(defvar UnitTechnologySingletonFactory.jcell_instance :jnone)
(defun UnitTechnologySingletonFactory.jstatic_instance ()
  (when (eq UnitTechnologySingletonFactory.jcell_instance :jnone) (setq UnitTechnologySingletonFactory.jcell_instance nil) (setq UnitTechnologySingletonFactory.jcell_instance (UnitTechnologySingletonFactory.jnew_0)))
  UnitTechnologySingletonFactory.jcell_instance)
(defun UnitTechnologySingletonFactory.jset_instance (value) (setq UnitTechnologySingletonFactory.jcell_instance value))
(gv-define-simple-setter UnitTechnologySingletonFactory.jstatic_instance UnitTechnologySingletonFactory.jset_instance)

    
(defun UnitTechnologySingletonFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UnitTechnologySingletonFactory.jstatic_instance)))))

    
(defun UnitTechnologySingletonFactory.jnew_0 ()
  (let ((this (make-instance 'UnitTechnologySingletonFactory)))
    (UnitTechnologySingletonFactory.jinit_0 this)
    this))

(defun UnitTechnologySingletonFactory.jinit_0 (this)
    
    
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this UnitTechnologySingletonFactory))
  (let ()
    (cl-block jreturn
        (jm_setDamage_1 this 0)
        (jm_setHealth_1 this 0)
        (jm_setReload_1 this 0)
        (jm_setRepair_1 this 0)
        (jm_setSpeed_1 this 0))))

    
(unless (fboundp 'jm_getDamage_0) (cl-defgeneric jm_getDamage_0 (this)))
(cl-defmethod jm_getDamage_0 ((this UnitTechnologySingletonFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_damage)))))

    
(unless (fboundp 'jm_setDamage_1) (cl-defgeneric jm_setDamage_1 (this p1)))
(cl-defmethod jm_setDamage_1 ((this UnitTechnologySingletonFactory) l_damage)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_damage) l_damage))))

    
(unless (fboundp 'jm_getHealth_0) (cl-defgeneric jm_getHealth_0 (this)))
(cl-defmethod jm_getHealth_0 ((this UnitTechnologySingletonFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_health)))))

    
(unless (fboundp 'jm_setHealth_1) (cl-defgeneric jm_setHealth_1 (this p1)))
(cl-defmethod jm_setHealth_1 ((this UnitTechnologySingletonFactory) l_health)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_health) l_health))))

    
(unless (fboundp 'jm_getReload_0) (cl-defgeneric jm_getReload_0 (this)))
(cl-defmethod jm_getReload_0 ((this UnitTechnologySingletonFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_reload)))))

    
(unless (fboundp 'jm_setReload_1) (cl-defgeneric jm_setReload_1 (this p1)))
(cl-defmethod jm_setReload_1 ((this UnitTechnologySingletonFactory) l_reload)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_reload) l_reload))))

    
(unless (fboundp 'jm_getRepair_0) (cl-defgeneric jm_getRepair_0 (this)))
(cl-defmethod jm_getRepair_0 ((this UnitTechnologySingletonFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_repair)))))

    
(unless (fboundp 'jm_setRepair_1) (cl-defgeneric jm_setRepair_1 (this p1)))
(cl-defmethod jm_setRepair_1 ((this UnitTechnologySingletonFactory) l_repair)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_repair) l_repair))))

    
(unless (fboundp 'jm_getSpeed_0) (cl-defgeneric jm_getSpeed_0 (this)))
(cl-defmethod jm_getSpeed_0 ((this UnitTechnologySingletonFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_speed)))))

    
(unless (fboundp 'jm_setSpeed_1) (cl-defgeneric jm_setSpeed_1 (this p1)))
(cl-defmethod jm_setSpeed_1 ((this UnitTechnologySingletonFactory) l_speed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_speed) l_speed))))


(JR.classPackage "UnitTechnologySingletonFactory" "org.allbinary.game.rts.technology")

