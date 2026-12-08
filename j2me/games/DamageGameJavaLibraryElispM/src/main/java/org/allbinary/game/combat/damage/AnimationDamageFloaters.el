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

(defclass AnimationDamageFloaters (DamageFloaters)
  ((f_logUtil :initform nil)
   (f_layerInterface :initform nil)
   (f_animationInterfaceArray :initform nil)
   (f_circularIndexUtil :initform nil)
   (f_dx :initform 0)
   (f_dy :initform 0)))

    
(defun AnimationDamageFloaters.jnew_4 (l_layerInterface l_animationInterfaceArray l_dx l_dy)
  (let ((this (make-instance 'AnimationDamageFloaters)))
    (AnimationDamageFloaters.jinit_4 this l_layerInterface l_animationInterfaceArray l_dx l_dy)
    this))

(defun AnimationDamageFloaters.jinit_4 (this l_layerInterface l_animationInterfaceArray l_dx l_dy)
  (JR.superInit "DamageFloaters" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
  (let (l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterfaceArray) l_animationInterfaceArray)
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_animationInterfaceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_setFrame_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) (JR.i32 (- (jm_getSize_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index)) 1))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (setf (JR.lexicalField this 'f_layerInterface) l_layerInterface)
        (setf (JR.lexicalField this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 (length (JR.lexicalField this 'f_animationInterfaceArray))))
        (setf (JR.lexicalField this 'f_dx) l_dx)
        (setf (JR.lexicalField this 'f_dy) l_dy)))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this AnimationDamageFloaters) l_damage)
  (let (l_i)
    (cl-block jreturn
        (setf l_i (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (jm_setFrame_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_i) 0)
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this AnimationDamageFloaters) l_graphics)
  (let (l_viewPosition l_x l_y l_animationInterface l_delta l_index l_commonStrings l_canvasStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_viewPosition (jm_getViewPosition_0 (JR.lexicalField this 'f_layerInterface)))
            (setf l_x (jm_getX_0 l_viewPosition))
            (setf l_y (jm_getY_0 l_viewPosition))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
                    (cl-block jcontinue
                (setf l_animationInterface (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index))
                (if (< (jm_getFrame_0 l_animationInterface) (JR.i32 (- (jm_getAnimationSize_0 l_animationInterface) 1)))
                    (progn
                    (setf l_delta (JR.i32 (* (jm_getFrame_0 l_animationInterface) 20)))
                    (jm_paintXY_3 l_animationInterface l_graphics (JR.i32 (+ l_x (JR.lexicalField this 'f_dx))) (JR.i32 (+ (JR.i32 (- l_y l_delta)) (JR.lexicalField this 'f_dy))))
                    (jm_nextFrame_0 l_animationInterface))))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (setf l_canvasStrings (CanvasStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_canvasStrings 'f_PAINT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AnimationDamageFloaters" "DamageFloaters")


(JR.classPackage "AnimationDamageFloaters" "org.allbinary.game.combat.damage")

