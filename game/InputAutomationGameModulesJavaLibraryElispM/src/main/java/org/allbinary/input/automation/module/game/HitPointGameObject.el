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
;;;; package org.allbinary.input.automation.module.game

(defclass HitPointGameObject (MeteredGameObject)
  ((f_damaged :initform nil)
   (f_closeDeath :initform nil)
   (f_HP_LABEL :initform nil)
   (f_IS_DAMAGED_LABEL :initform nil)
   (f_IS_CLOSE_DEATH_LABEL :initform nil)))

(JR.registerInterfaces (quote HitPointGameObject) (quote (HitPointGameObjectInterface )))

    
(defun HitPointGameObject.jnew_4 (l_bufferedImage l_minX l_maxX l_y)
  (let ((this (make-instance 'HitPointGameObject)))
    (HitPointGameObject.jinit_4 this l_bufferedImage l_minX l_maxX l_y)
    this))

(defun HitPointGameObject.jinit_4 (this l_bufferedImage l_minX l_maxX l_y)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "MeteredGameObject" 4 this l_bufferedImage l_minX l_maxX l_y)
    (setf (slot-value this 'f_damaged) nil)
    (setf (slot-value this 'f_closeDeath) nil)
    (setf (slot-value this 'f_HP_LABEL) "HP: ")
    (setf (slot-value this 'f_IS_DAMAGED_LABEL) "isDamaged: ")
    (setf (slot-value this 'f_IS_CLOSE_DEATH_LABEL) "isCloseDeath: ") nil)
        (if (< (jm_doubleValue_0 (aref (jm_getRatios_0 this) (JR.i32 (- (length l_bufferedImage) 1)))) (float 1.0))
            (progn
            (jm_setDamaged_1 this t))
            (progn
            (jm_setDamaged_1 this nil)))
        (if (> (jm_doubleValue_0 (aref (jm_getRatios_0 this) (JR.i32 (- (length l_bufferedImage) 1)))) (float 0.25))
            (progn
            (setf (JR.lexicalField this 'f_closeDeath) nil))
            (progn
            (setf (JR.lexicalField this 'f_closeDeath) t)))))
  this)

    
(unless (fboundp 'jm_isMoreThan_1) (cl-defgeneric jm_isMoreThan_1 (this p1)))
(cl-defmethod jm_isMoreThan_1 ((this HitPointGameObject) l_aFloat)
  (let ()
    (cl-block jreturn
        (if (> (jm_doubleValue_0 (aref (jm_getRatios_0 this) (JR.i32 (- (length (jm_getRatios_0 this)) 1)))) (float l_aFloat))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isCloseDeath_0) (cl-defgeneric jm_isCloseDeath_0 (this)))
(cl-defmethod jm_isCloseDeath_0 ((this HitPointGameObject))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_closeDeath)))))

    
(unless (fboundp 'jm_setCloseDeath_1) (cl-defgeneric jm_setCloseDeath_1 (this p1)))
(cl-defmethod jm_setCloseDeath_1 ((this HitPointGameObject) l_closeDeath)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_closeDeath) l_closeDeath))))

    
(unless (fboundp 'jm_isDamaged_0) (cl-defgeneric jm_isDamaged_0 (this)))
(cl-defmethod jm_isDamaged_0 ((this HitPointGameObject))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_damaged)))))

    
(unless (fboundp 'jm_setDamaged_1) (cl-defgeneric jm_setDamaged_1 (this p1)))
(cl-defmethod jm_setDamaged_1 ((this HitPointGameObject) l_damaged)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_damaged) l_damaged))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this HitPointGameObject))
  (let (l_commonSeps l_stringBuffer)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_HP_LABEL))
        (jm_append_1 l_stringBuffer (JR.superCall (quote MeteredGameObject) (function jm_toString_0) this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IS_DAMAGED_LABEL))
        (jm_appendboolean_1 l_stringBuffer (jm_isDamaged_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_IS_CLOSE_DEATH_LABEL))
        (jm_appendboolean_1 l_stringBuffer (jm_isCloseDeath_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "HitPointGameObject" "MeteredGameObject")
(JR.inheritStatics "HitPointGameObject" "HitPointGameObjectInterface")


(JR.classPackage "HitPointGameObject" "org.allbinary.input.automation.module.game")

