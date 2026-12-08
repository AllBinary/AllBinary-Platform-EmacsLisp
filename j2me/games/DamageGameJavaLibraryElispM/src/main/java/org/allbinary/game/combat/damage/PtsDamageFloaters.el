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

(defclass PtsDamageFloaters (DamageFloaters)
  ((f_basicSetColorUtil :initform nil)
   (f_layerInterface :initform nil)
   (f_lastDamage :initform nil)
   (f_lastDamageString :initform nil)
   (f_lastDamageStringSizeArray :initform nil)
   (f_circularIndexUtil :initform nil)
   (f_primitiveLongUtil :initform nil)
   (f_myRandomFactory :initform nil)))

(defvar PtsDamageFloaters.jcell_basicColorArrayIndexer :jnone)
(defun PtsDamageFloaters.jstatic_basicColorArrayIndexer ()
  (when (eq PtsDamageFloaters.jcell_basicColorArrayIndexer :jnone) (setq PtsDamageFloaters.jcell_basicColorArrayIndexer nil) (setq PtsDamageFloaters.jcell_basicColorArrayIndexer (BasicColorArrayIndexer.jnew_1 (vector (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_YELLOW) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLUE)))))
  PtsDamageFloaters.jcell_basicColorArrayIndexer)
(defun PtsDamageFloaters.jset_basicColorArrayIndexer (value) (setq PtsDamageFloaters.jcell_basicColorArrayIndexer value))
(gv-define-simple-setter PtsDamageFloaters.jstatic_basicColorArrayIndexer PtsDamageFloaters.jset_basicColorArrayIndexer)

    
(defun PtsDamageFloaters.jnew_1 (l_layerInterface)
  (let ((this (make-instance 'PtsDamageFloaters)))
    (PtsDamageFloaters.jinit_1 this l_layerInterface)
    this))

(defun PtsDamageFloaters.jinit_1 (this l_layerInterface)
  (JR.superInit "DamageFloaters" 0 this)
    (setf (slot-value this 'f_basicSetColorUtil) (BasicColorSetUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_lastDamage) (JR.tagArray "I" (JR.newArray 0 5)))
    (setf (slot-value this 'f_lastDamageString) (JR.newArray 0 5 0))
    (setf (slot-value this 'f_lastDamageStringSizeArray) (JR.tagArray "I" (JR.newArray 0 5)))
    (setf (slot-value this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 5))
    
    (setf (slot-value this 'f_myRandomFactory) (MyRandomFactory.jm_getInstance_0))
  (let (l_CHAR_ARRAY l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 100000))
        (setf (JR.lexicalField this 'f_layerInterface) l_layerInterface)
        (setf l_CHAR_ARRAY (jm_getZeroCharArray_0 (CharArrayFactory.jm_getInstance_0)))
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_lastDamageString)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_lastDamageString) l_index) l_CHAR_ARRAY))
                (setf l_index (JR.i32 (- l_index 1))))))))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this PtsDamageFloaters) l_damage)
  (let (l_index)
    (cl-block jreturn
        (setf l_index (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (setf (aref (JR.lexicalField this 'f_lastDamage) l_index) l_damage)
        (setf (aref (JR.lexicalField this 'f_lastDamageString) l_index) (jm_getCharArray_1 (JR.lexicalField this 'f_primitiveLongUtil) (aref (JR.lexicalField this 'f_lastDamage) l_index)))
        (setf (aref (JR.lexicalField this 'f_lastDamageStringSizeArray) l_index) (jm_getCurrentTotalDigits_0 (JR.lexicalField this 'f_primitiveLongUtil)))
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this PtsDamageFloaters) l_graphics)
  (let (l_viewPosition l_x l_y l_delta l_index)
    (cl-block jreturn
        (setf l_viewPosition (jm_getViewPosition_0 (JR.lexicalField this 'f_layerInterface)))
        (setf l_x (jm_getX_0 l_viewPosition))
        (setf l_y (jm_getY_0 l_viewPosition))
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_lastDamage)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (if (/= (aref (JR.lexicalField this 'f_lastDamage) l_index) 0)
                (progn
                (setf l_delta (JR.i32 (* 10 (JR.i32 (+ l_index 2)))))
                (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_get_0 (PtsDamageFloaters.jstatic_basicColorArrayIndexer)))
                (jm_drawChars_6 l_graphics (aref (JR.lexicalField this 'f_lastDamageString) l_index) 0 (aref (JR.lexicalField this 'f_lastDamageStringSizeArray) l_index) (JR.i32 (- l_x (jm_getNextInt_1 (JR.lexicalField this 'f_myRandomFactory) l_delta))) (JR.i32 (- l_y l_delta)) 0)
                (jm_next_0 (PtsDamageFloaters.jstatic_basicColorArrayIndexer))))
            (setf (aref (JR.lexicalField this 'f_lastDamage) l_index) 0))
                (setf l_index (JR.i32 (- l_index 1)))))))))
(JR.inheritStatics "PtsDamageFloaters" "DamageFloaters")


(JR.classPackage "PtsDamageFloaters" "org.allbinary.game.combat.damage")

