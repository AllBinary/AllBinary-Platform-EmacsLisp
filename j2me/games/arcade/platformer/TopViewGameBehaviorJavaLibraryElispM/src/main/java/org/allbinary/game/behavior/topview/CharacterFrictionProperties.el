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
;;;; package org.allbinary.game.behavior.topview

(defclass CharacterFrictionProperties (FrictionProperties)
  ((f_WATER_FRICTION_NOMINATOR :initform 0)
   (f_AIR_FRICTION_NOMINATOR :initform 0)
   (f_COLLISION_FRICTION_NOMINATOR :initform 0)))

    
(defun CharacterFrictionProperties.jnew_3 (l_airFriction l_waterFriction l_collisionFriction)
  (let ((this (make-instance 'CharacterFrictionProperties)))
    (CharacterFrictionProperties.jinit_3 this l_airFriction l_waterFriction l_collisionFriction)
    this))

(defun CharacterFrictionProperties.jinit_3 (this l_airFriction l_waterFriction l_collisionFriction)
  (JR.superInit "FrictionProperties" 0 this)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_AIR_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) l_airFriction)))
        (setf (JR.lexicalField this 'f_COLLISION_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) l_collisionFriction)))
        (setf (JR.lexicalField this 'f_WATER_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) l_waterFriction)))))
  this)

    
(unless (fboundp 'jm_getWATER_FRICTION_NOMINATOR_0) (cl-defgeneric jm_getWATER_FRICTION_NOMINATOR_0 (this)))
(cl-defmethod jm_getWATER_FRICTION_NOMINATOR_0 ((this CharacterFrictionProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_WATER_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getAIR_FRICTION_NOMINATOR_0) (cl-defgeneric jm_getAIR_FRICTION_NOMINATOR_0 (this)))
(cl-defmethod jm_getAIR_FRICTION_NOMINATOR_0 ((this CharacterFrictionProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_AIR_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getCOLLISION_FRICTION_NOMINATOR_0) (cl-defgeneric jm_getCOLLISION_FRICTION_NOMINATOR_0 (this)))
(cl-defmethod jm_getCOLLISION_FRICTION_NOMINATOR_0 ((this CharacterFrictionProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_COLLISION_FRICTION_NOMINATOR)))))
(JR.inheritStatics "CharacterFrictionProperties" "FrictionProperties")


(JR.classPackage "CharacterFrictionProperties" "org.allbinary.game.behavior.topview")

