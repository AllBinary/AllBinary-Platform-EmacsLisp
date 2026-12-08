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
;;;; package org.allbinary.game.physics.velocity

(defclass BasicVelocityProperties (JObject)
  ((f_logUtil :initform nil)
   (f_velocityXBasicDecimal :initform nil)
   (f_velocityYBasicDecimal :initform nil)
   (f_velocityZBasicDecimal :initform nil)
   (f_axisMathVectorUtil :initform nil)
   (f_directionUtil :initform nil)))

(JR.registerInterfaces (quote BasicVelocityProperties) (quote (BasicVelocityInterface )))

    
(defun BasicVelocityProperties.jnew_0 ()
  (let ((this (make-instance 'BasicVelocityProperties)))
    (BasicVelocityProperties.jinit_0 this)
    this))

(defun BasicVelocityProperties.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    (setf (slot-value this 'f_axisMathVectorUtil) (AxisMathVectorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_directionUtil) (DirectionUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_velocityXBasicDecimal) (BasicDecimal.jnew_1 0))
        (setf (JR.lexicalField this 'f_velocityYBasicDecimal) (BasicDecimal.jnew_1 0))
        (setf (JR.lexicalField this 'f_velocityZBasicDecimal) (BasicDecimal.jnew_1 0))))
  this)

    
(unless (fboundp 'jm_zero_0) (cl-defgeneric jm_zero_0 (this)))
(cl-defmethod jm_zero_0 ((this BasicVelocityProperties))
  (let ()
    (cl-block jreturn
        (jm_setint_1 (JR.lexicalField this 'f_velocityXBasicDecimal) 0)
        (jm_setint_1 (JR.lexicalField this 'f_velocityYBasicDecimal) 0)
        (jm_setint_1 (JR.lexicalField this 'f_velocityZBasicDecimal) 0))))

    
(unless (fboundp 'jm_getVelocityXBasicDecimalP_0) (cl-defgeneric jm_getVelocityXBasicDecimalP_0 (this)))
(cl-defmethod jm_getVelocityXBasicDecimalP_0 ((this BasicVelocityProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_velocityXBasicDecimal)))))

    
(unless (fboundp 'jm_getVelocityYBasicDecimalP_0) (cl-defgeneric jm_getVelocityYBasicDecimalP_0 (this)))
(cl-defmethod jm_getVelocityYBasicDecimalP_0 ((this BasicVelocityProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_velocityYBasicDecimal)))))

    
(unless (fboundp 'jm_getVelocityZBasicDecimalP_0) (cl-defgeneric jm_getVelocityZBasicDecimalP_0 (this)))
(cl-defmethod jm_getVelocityZBasicDecimalP_0 ((this BasicVelocityProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_velocityZBasicDecimal)))))

    
(unless (fboundp 'jm_setVelocityWithBigDecimalAndDirection_3) (cl-defgeneric jm_setVelocityWithBigDecimalAndDirection_3 (this p1 p2 p3)))
(cl-defmethod jm_setVelocityWithBigDecimalAndDirection_3 ((this BasicVelocityProperties) l_magnitudeBasicDecimal l_direction l_otherDirection)
  (let (l_angle l_otherAngle)
    (cl-block jreturn
        (setf l_angle (jm_getAngle_1 (JR.lexicalField this 'f_directionUtil) l_direction))
        (setf l_otherAngle (jm_getAngle_1 (JR.lexicalField this 'f_directionUtil) l_otherDirection))
        (jm_setVelocityWithBigDecimal_3 this l_magnitudeBasicDecimal l_angle l_otherAngle))))

    
(unless (fboundp 'jm_setVelocityWithDirection_3) (cl-defgeneric jm_setVelocityWithDirection_3 (this p1 p2 p3)))
(cl-defmethod jm_setVelocityWithDirection_3 ((this BasicVelocityProperties) l_magnitude l_direction l_otherDirection)
  (let (l_angle l_otherAngle)
    (cl-block jreturn
        (setf l_angle (jm_getAngle_1 (JR.lexicalField this 'f_directionUtil) l_direction))
        (setf l_otherAngle (jm_getAngle_1 (JR.lexicalField this 'f_directionUtil) l_otherDirection))
        (jm_setVelocity_3 this l_magnitude l_angle l_otherAngle))))

    
(unless (fboundp 'jm_addVelocityWithBigDecimalAndDirection_3) (cl-defgeneric jm_addVelocityWithBigDecimalAndDirection_3 (this p1 p2 p3)))
(cl-defmethod jm_addVelocityWithBigDecimalAndDirection_3 ((this BasicVelocityProperties) l_magnitudeBasicDecimal l_direction l_otherDirection)
  (let (l_angle l_otherAngle)
    (cl-block jreturn
        (setf l_angle (jm_getAngle_1 (JR.lexicalField this 'f_directionUtil) l_direction))
        (setf l_otherAngle (jm_getAngle_1 (JR.lexicalField this 'f_directionUtil) l_otherDirection))
        (jm_addVelocityWithBigDecimal_3 this l_magnitudeBasicDecimal l_angle l_otherAngle))))

    
(unless (fboundp 'jm_addVelocityWithDirection_3) (cl-defgeneric jm_addVelocityWithDirection_3 (this p1 p2 p3)))
(cl-defmethod jm_addVelocityWithDirection_3 ((this BasicVelocityProperties) l_magnitude l_direction l_otherDirection)
  (let (l_angle l_otherAngle)
    (cl-block jreturn
        (setf l_angle (jm_getAngle_1 (JR.lexicalField this 'f_directionUtil) l_direction))
        (setf l_otherAngle (jm_getAngle_1 (JR.lexicalField this 'f_directionUtil) l_otherDirection))
        (jm_addVelocity_3 this l_magnitude l_angle l_otherAngle))))

    
(unless (fboundp 'jm_setVelocityWithBigDecimal_3) (cl-defgeneric jm_setVelocityWithBigDecimal_3 (this p1 p2 p3)))
(cl-defmethod jm_setVelocityWithBigDecimal_3 ((this BasicVelocityProperties) l_magnitudeBasicDecimal l_angle l_otherAngle)
  (let (l_magnitude)
    (cl-block jreturn
        (setf l_magnitude (jm_getUnscaled_0 l_magnitudeBasicDecimal))
        (jm_setVelocity_3 this l_magnitude l_angle l_otherAngle))))

    
(unless (fboundp 'jm_addVelocityWithBigDecimal_3) (cl-defgeneric jm_addVelocityWithBigDecimal_3 (this p1 p2 p3)))
(cl-defmethod jm_addVelocityWithBigDecimal_3 ((this BasicVelocityProperties) l_magnitudeBasicDecimal l_angle l_otherAngle)
  (let (l_magnitude)
    (cl-block jreturn
        (setf l_magnitude (jm_getUnscaled_0 l_magnitudeBasicDecimal))
        (jm_addVelocity_3 this l_magnitude l_angle l_otherAngle))))

    
(unless (fboundp 'jm_setVelocity_3) (cl-defgeneric jm_setVelocity_3 (this p1 p2 p3)))
(cl-defmethod jm_setVelocity_3 ((this BasicVelocityProperties) l_magnitude l_angle l_otherAngle)
  (let ()
    (cl-block jreturn
        (jm_setVelocityi_3 this l_magnitude (JR.i32 (jm_getValue_0 l_angle)) (JR.i32 (jm_getValue_0 l_otherAngle))))))

    
(unless (fboundp 'jm_addVelocity_3) (cl-defgeneric jm_addVelocity_3 (this p1 p2 p3)))
(cl-defmethod jm_addVelocity_3 ((this BasicVelocityProperties) l_magnitude l_angle l_otherAngle)
  (let ()
    (cl-block jreturn
        (jm_addVelocityi_3 this l_magnitude (JR.i32 (jm_getValue_0 l_angle)) (JR.i32 (jm_getValue_0 l_otherAngle))))))

    
(unless (fboundp 'jm_setVelocityi_3) (cl-defgeneric jm_setVelocityi_3 (this p1 p2 p3)))
(cl-defmethod jm_setVelocityi_3 ((this BasicVelocityProperties) l_magnitude l_angle l_otherAngle)
  (let (l_xVector l_yVector l_zVector)
    (cl-block jreturn
        (setf l_xVector (JR.ldiv (jm_calculateX_2 (JR.lexicalField this 'f_axisMathVectorUtil) l_magnitude l_angle) (JR.i64 (jm_getScaledFactorValue_0 (JR.lexicalField this 'f_velocityXBasicDecimal)))))
        (setf l_yVector (JR.ldiv (jm_calculateY_2 (JR.lexicalField this 'f_axisMathVectorUtil) l_magnitude l_angle) (JR.i64 (jm_getScaledFactorValue_0 (JR.lexicalField this 'f_velocityYBasicDecimal)))))
        (setf l_zVector (JR.ldiv (jm_calculateZ_2 (JR.lexicalField this 'f_axisMathVectorUtil) l_magnitude l_otherAngle) (JR.i64 (jm_getScaledFactorValue_0 (JR.lexicalField this 'f_velocityZBasicDecimal)))))
        (jm_setlong_1 (JR.lexicalField this 'f_velocityXBasicDecimal) l_xVector)
        (jm_setlong_1 (JR.lexicalField this 'f_velocityYBasicDecimal) l_yVector)
        (jm_setlong_1 (JR.lexicalField this 'f_velocityZBasicDecimal) l_zVector))))

    
(unless (fboundp 'jm_addVelocityi_3) (cl-defgeneric jm_addVelocityi_3 (this p1 p2 p3)))
(cl-defmethod jm_addVelocityi_3 ((this BasicVelocityProperties) l_magnitude l_angle l_otherAngle)
  (let (l_xVector l_yVector l_zVector)
    (cl-block jreturn
        (setf l_xVector (JR.ldiv (jm_calculateX_2 (JR.lexicalField this 'f_axisMathVectorUtil) l_magnitude l_angle) (JR.i64 (jm_getScaledFactorValue_0 (JR.lexicalField this 'f_velocityXBasicDecimal)))))
        (setf l_yVector (JR.ldiv (jm_calculateY_2 (JR.lexicalField this 'f_axisMathVectorUtil) l_magnitude l_angle) (JR.i64 (jm_getScaledFactorValue_0 (JR.lexicalField this 'f_velocityYBasicDecimal)))))
        (setf l_zVector (JR.ldiv (jm_calculateZ_2 (JR.lexicalField this 'f_axisMathVectorUtil) l_magnitude l_otherAngle) (JR.i64 (jm_getScaledFactorValue_0 (JR.lexicalField this 'f_velocityZBasicDecimal)))))
        (jm_addlong_1 (JR.lexicalField this 'f_velocityXBasicDecimal) l_xVector)
        (jm_addlong_1 (JR.lexicalField this 'f_velocityYBasicDecimal) l_yVector)
        (jm_addlong_1 (JR.lexicalField this 'f_velocityZBasicDecimal) l_zVector))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicVelocityProperties))
  (let (l_commonSeps l_positionStrings l_stringBuffer l_stringUtil)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_positionStrings (PositionStrings.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (jm_append_1 l_stringBuffer "Velocity ")
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_X_LABEL))
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (JR.lexicalField this 'f_velocityXBasicDecimal)))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Y_LABEL))
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (JR.lexicalField this 'f_velocityYBasicDecimal)))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value l_positionStrings 'f_Z_LABEL))
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (JR.lexicalField this 'f_velocityZBasicDecimal)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "BasicVelocityProperties" "BasicVelocityInterface")


(JR.classPackage "BasicVelocityProperties" "org.allbinary.game.physics.velocity")

