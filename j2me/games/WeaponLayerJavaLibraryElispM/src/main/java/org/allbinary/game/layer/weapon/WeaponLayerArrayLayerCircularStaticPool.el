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
;;;; package org.allbinary.game.layer.weapon

(defclass WeaponLayerArrayLayerCircularStaticPool (JObject)
  ((f_MAX :initform 0)
   (f_circularIndexUtil :initform nil)
   (f_WEAPONLAYER_ARRAY :initform nil)
   (f_TWO_WEAPONLAYER_ARRAY :initform nil)
   (f_THREE_WEAPONLAYER_ARRAY :initform nil)))

(defvar WeaponLayerArrayLayerCircularStaticPool.jcell_instance :jnone)
(defun WeaponLayerArrayLayerCircularStaticPool.jstatic_instance ()
  (when (eq WeaponLayerArrayLayerCircularStaticPool.jcell_instance :jnone) (setq WeaponLayerArrayLayerCircularStaticPool.jcell_instance nil) (setq WeaponLayerArrayLayerCircularStaticPool.jcell_instance (WeaponLayerArrayLayerCircularStaticPool.jnew_0)))
  WeaponLayerArrayLayerCircularStaticPool.jcell_instance)
(defun WeaponLayerArrayLayerCircularStaticPool.jset_instance (value) (setq WeaponLayerArrayLayerCircularStaticPool.jcell_instance value))
(gv-define-simple-setter WeaponLayerArrayLayerCircularStaticPool.jstatic_instance WeaponLayerArrayLayerCircularStaticPool.jset_instance)

(defun WeaponLayerArrayLayerCircularStaticPool.jnew_0 ()
  (let ((this (make-instance 'WeaponLayerArrayLayerCircularStaticPool)))
    (WeaponLayerArrayLayerCircularStaticPool.jinit_0 this)
    this))

(defun WeaponLayerArrayLayerCircularStaticPool.jinit_0 (this)
    (setf (slot-value this 'f_MAX) 5)
    (setf (slot-value this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 (JR.lexicalField this 'f_MAX)))
    (setf (slot-value this 'f_WEAPONLAYER_ARRAY) (JR.newArray nil (JR.i32 (* (JR.lexicalField this 'f_MAX) 2))))
    (setf (slot-value this 'f_TWO_WEAPONLAYER_ARRAY) (JR.newArray nil (JR.lexicalField this 'f_MAX)))
    (setf (slot-value this 'f_THREE_WEAPONLAYER_ARRAY) (JR.newArray nil (JR.lexicalField this 'f_MAX)))
  this)

    
(defun WeaponLayerArrayLayerCircularStaticPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WeaponLayerArrayLayerCircularStaticPool.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this WeaponLayerArrayLayerCircularStaticPool))
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_MAX))
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_WEAPONLAYER_ARRAY) l_index) (JR.newArray nil 1))
            (setf (aref (JR.lexicalField this 'f_TWO_WEAPONLAYER_ARRAY) l_index) (JR.newArray nil 2))
            (setf (aref (JR.lexicalField this 'f_THREE_WEAPONLAYER_ARRAY) l_index) (JR.newArray nil 3)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_WEAPONLAYER_ARRAY) (JR.lexicalField this 'f_WEAPONLAYER_ARRAY))
        (setf (JR.lexicalField this 'f_TWO_WEAPONLAYER_ARRAY) (JR.lexicalField this 'f_TWO_WEAPONLAYER_ARRAY))
        (setf (JR.lexicalField this 'f_THREE_WEAPONLAYER_ARRAY) (JR.lexicalField this 'f_THREE_WEAPONLAYER_ARRAY)))))

    
(unless (fboundp 'jm_getWeaponLayerArrays_1) (cl-defgeneric jm_getWeaponLayerArrays_1 (this p1)))
(cl-defmethod jm_getWeaponLayerArrays_1 ((this WeaponLayerArrayLayerCircularStaticPool) l_size)
  (let ()
    (cl-block jreturn
        (if (= l_size 1)
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_WEAPONLAYER_ARRAY)))
            (if (= l_size 2)
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_TWO_WEAPONLAYER_ARRAY)))
            (if (= l_size 3)
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_THREE_WEAPONLAYER_ARRAY))))))
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getInstanceArray_1) (cl-defgeneric jm_getInstanceArray_1 (this p1)))
(cl-defmethod jm_getInstanceArray_1 ((this WeaponLayerArrayLayerCircularStaticPool) l_size)
  (let (l_weaponLayerArray)
    (cl-block jreturn
        (setf l_weaponLayerArray (aref (jm_getWeaponLayerArrays_1 this l_size) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil))
        (cl-return-from jreturn l_weaponLayerArray))))


(JR.classPackage "WeaponLayerArrayLayerCircularStaticPool" "org.allbinary.game.layer.weapon")

