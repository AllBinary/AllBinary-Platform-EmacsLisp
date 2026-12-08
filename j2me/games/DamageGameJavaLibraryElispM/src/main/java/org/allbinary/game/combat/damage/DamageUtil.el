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
;;;; package org.allbinary.game.combat.damage

(defclass DamageUtil (JObject)
  ((f_logUtil :initform nil)
   (f_COLLIDE :initform nil)))

(defvar DamageUtil.jcell_instance :jnone)
(defun DamageUtil.jstatic_instance ()
  (when (eq DamageUtil.jcell_instance :jnone) (setq DamageUtil.jcell_instance nil) (setq DamageUtil.jcell_instance (DamageUtil.jnew_0)))
  DamageUtil.jcell_instance)
(defun DamageUtil.jset_instance (value) (setq DamageUtil.jcell_instance value))
(gv-define-simple-setter DamageUtil.jstatic_instance DamageUtil.jset_instance)

    
(defun DamageUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DamageUtil.jstatic_instance)))))

    
(defun DamageUtil.jnew_0 ()
  (let ((this (make-instance 'DamageUtil)))
    (DamageUtil.jinit_0 this)
    this))

(defun DamageUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_COLLIDE) "collide")
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this DamageUtil) l_damageableInterface l_damageableInterface2)
  (let ()
    (cl-block jreturn
        (jm_damage_2 l_damageableInterface (jm_getDamage_1 l_damageableInterface2 0) 0))))

    
(unless (fboundp 'jm_debugDamage_2) (cl-defgeneric jm_debugDamage_2 (this p1 p2)))
(cl-defmethod jm_debugDamage_2 ((this DamageUtil) l_collidableInterfaceCompositeInterface1 l_collidableInterfaceCompositeInterface)
  (let (l_collidableDestroyableDamageableLayer l_damage l_stringBuffer)
    (cl-block jreturn
        (setf l_collidableDestroyableDamageableLayer l_collidableInterfaceCompositeInterface)
        (setf l_damage (jm_getDamage_1 l_collidableDestroyableDamageableLayer 0))
        (if (> l_damage 20000)
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Collision ")
            (jm_append_1 l_stringBuffer (jm_toString_0 l_collidableInterfaceCompositeInterface1))
            (jm_append_1 l_stringBuffer " with: ")
            (jm_append_1 l_stringBuffer (jm_toString_0 l_collidableInterfaceCompositeInterface))
            (jm_append_1 l_stringBuffer " damage: ")
            (jm_appendint_1 l_stringBuffer l_damage)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) l_collidableInterfaceCompositeInterface1 (JR.lexicalField this 'f_COLLIDE)))))))


(JR.classPackage "DamageUtil" "org.allbinary.game.combat.damage")

