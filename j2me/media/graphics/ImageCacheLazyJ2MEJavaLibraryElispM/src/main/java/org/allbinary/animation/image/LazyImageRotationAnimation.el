;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.animation.image

(defclass LazyImageRotationAnimation (RotationAnimation)
  ((f_logUtil :initform nil)
   (f_layoutIndex :initform 0)
   (f_instanceId :initform 0)
   (f_animationInterfaceFactoryInterface :initform nil)
   (f_NULL_INDEX_ANIMATION :initform nil)
   (f_animation :initform nil)
   (f_scaleProperties :initform nil)))

(defclass LazyImageRotationAnimation_ActualRotationAnimation (RotationAnimation)
  ((f_lazyImageRotationAnimation :initform nil)
   (f_index :initform 0)))

            
(defun LazyImageRotationAnimation_ActualRotationAnimation.jnew_1 (l_lazyImageRotationAnimation)
  (let ((this (make-instance 'LazyImageRotationAnimation_ActualRotationAnimation)))
    (JR.rememberOuter this)
    (LazyImageRotationAnimation_ActualRotationAnimation.jinit_1 this l_lazyImageRotationAnimation)
    this))

(defun LazyImageRotationAnimation_ActualRotationAnimation.jinit_1 (this l_lazyImageRotationAnimation)
  (let ()
    (cl-block jreturn
                (progn (JR.superInit "RotationAnimation" 3 this (AngleInfo.jm_getInstance_1 (slot-value (AngleFactory.jm_getInstance_0) 'f_QUARTER_TOTAL_ANGLE)) (CircularIndexUtil.jm_createInstance_1 4) (JR.lexicalField this 'f_animationBehavior))
            
             nil)
                (setf (JR.lexicalField this 'f_lazyImageRotationAnimation) l_lazyImageRotationAnimation)))
  this)

            
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this LazyImageRotationAnimation_ActualRotationAnimation) l_index)
  (let ()
    (cl-block jreturn
                (setf (JR.lexicalField this 'f_index) l_index))))

            
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this LazyImageRotationAnimation_ActualRotationAnimation))
  (let ()
    (cl-block jreturn
                (cl-return-from jreturn (JR.lexicalField this 'f_index)))))

            
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this LazyImageRotationAnimation_ActualRotationAnimation) l_graphics l_x l_y)
  (let (l_logUtil)
    (cl-block jreturn
                (condition-case jcaught (progn
                    (jm_insertFirst_1 (ImageCacheFactory.jm_getInstance_0) (JR.enclosing this (quote LazyImageRotationAnimation)))
                    (setf (slot-value (JR.lexicalField this 'f_lazyImageRotationAnimation) 'f_animation) (slot-value (JR.lexicalField this 'f_lazyImageRotationAnimation) 'f_NULL_INDEX_ANIMATION))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (setf l_logUtil (LogUtil.jm_getInstance_0))
                    (jm_put_4 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

            
(unless (fboundp 'jm_paintThreedXYZ_4) (cl-defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintThreedXYZ_4 ((this LazyImageRotationAnimation_ActualRotationAnimation) l_graphics l_x l_y l_z)
  (let (l_logUtil)
    (cl-block jreturn
                (condition-case jcaught (progn
                    (jm_insertFirst_1 (ImageCacheFactory.jm_getInstance_0) (JR.enclosing this (quote LazyImageRotationAnimation)))
                    (setf (slot-value (JR.lexicalField this 'f_lazyImageRotationAnimation) 'f_animation) (slot-value (JR.lexicalField this 'f_lazyImageRotationAnimation) 'f_NULL_INDEX_ANIMATION))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (setf l_logUtil (LogUtil.jm_getInstance_0))
                    (jm_put_4 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "LazyImageRotationAnimation_ActualRotationAnimation" "RotationAnimation")


(defvar LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION :jnone)
(defun LazyImageRotationAnimation.jstatic_SET_REAL_ANIMATION ()
  (when (eq LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION :jnone) (setq LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION nil) (setq LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION "setRealAnimation"))
  LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION)
(defun LazyImageRotationAnimation.jset_SET_REAL_ANIMATION (value) (setq LazyImageRotationAnimation.jcell_SET_REAL_ANIMATION value))
(gv-define-simple-setter LazyImageRotationAnimation.jstatic_SET_REAL_ANIMATION LazyImageRotationAnimation.jset_SET_REAL_ANIMATION)

    
(defun LazyImageRotationAnimation.jnew_5 (l_layoutIndex l_instanceId l_scaleProperties l_animationInterfaceFactoryInterface l_animationBehavior)
  (let ((this (make-instance 'LazyImageRotationAnimation)))
    (LazyImageRotationAnimation.jinit_5 this l_layoutIndex l_instanceId l_scaleProperties l_animationInterfaceFactoryInterface l_animationBehavior)
    this))

(defun LazyImageRotationAnimation.jinit_5 (this l_layoutIndex l_instanceId l_scaleProperties l_animationInterfaceFactoryInterface l_animationBehavior)
  (let (l_imageCache l_logUtil)
    (cl-block jreturn
        (progn (JR.superInit "RotationAnimation" 3 this (AngleInfo.jm_getInstance_1 (slot-value (AngleFactory.jm_getInstance_0) 'f_QUARTER_TOTAL_ANGLE)) (CircularIndexUtil.jm_createInstance_1 4) l_animationBehavior)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    (setf (slot-value this 'f_scaleProperties) (ScaleProperties.jstatic_instance)) nil)
        (setf (JR.lexicalField this 'f_layoutIndex) l_layoutIndex)
        (setf (JR.lexicalField this 'f_instanceId) l_instanceId)
        (setf (JR.lexicalField this 'f_animationInterfaceFactoryInterface) l_animationInterfaceFactoryInterface)
        (setf l_imageCache (ImageCacheFactory.jm_getInstance_0))
        (jm_add_1 l_imageCache this)
        (setf (JR.lexicalField this 'f_scaleProperties) l_scaleProperties)
        (setf (JR.lexicalField this 'f_NULL_INDEX_ANIMATION) (jm_getInstance_1 (NullRotationAnimationFactory.jm_getFactoryInstance_0) 0))
        nil
        (setf (JR.lexicalField this 'f_animation) (let ((*JR.enclosingInstance* this)) (LazyImageRotationAnimation_ActualRotationAnimation.jnew_1 this)))))
  this)

    
(unless (fboundp 'jm_setRealAnimation_0) (cl-defgeneric jm_setRealAnimation_0 (this)))
(cl-defmethod jm_setRealAnimation_0 ((this LazyImageRotationAnimation))
  (let (l_animation)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_animation (JR.lexicalField this 'f_animation))
            (jm_setInitialScale_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterface) (JR.lexicalField this 'f_scaleProperties))
            (setf (JR.lexicalField this 'f_animation) (jm_getInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterface) (JR.lexicalField this 'f_instanceId)))
            (jm_setState_1 (JR.lexicalField this 'f_animation) l_animation)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (LazyImageRotationAnimation.jstatic_SET_REAL_ANIMATION) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setScale_2) (cl-defgeneric jm_setScale_2 (this p1 p2)))
(cl-defmethod jm_setScale_2 ((this LazyImageRotationAnimation) l_scaleX l_scaleY)
  (let ()
    (cl-block jreturn
        (jm_setScale_2 (JR.lexicalField this 'f_animation) l_scaleX l_scaleY))))

    
(unless (fboundp 'jm_getAnimationBehavior_0) (cl-defgeneric jm_getAnimationBehavior_0 (this)))
(cl-defmethod jm_getAnimationBehavior_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAnimationBehavior_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this LazyImageRotationAnimation) l_gl)
  (let ()
    (cl-block jreturn
        (jm_set_1 (JR.lexicalField this 'f_animation) l_gl))))

    
(unless (fboundp 'jm_setAlpha_1) (cl-defgeneric jm_setAlpha_1 (this p1)))
(cl-defmethod jm_setAlpha_1 ((this LazyImageRotationAnimation) l_alpha)
  (let ()
    (cl-block jreturn
        (jm_setAlpha_1 (JR.lexicalField this 'f_animation) l_alpha))))

    
(unless (fboundp 'jm_setDx_1) (cl-defgeneric jm_setDx_1 (this p1)))
(cl-defmethod jm_setDx_1 ((this LazyImageRotationAnimation) l_dx)
  (let ()
    (cl-block jreturn
        (jm_setDx_1 (JR.lexicalField this 'f_animation) l_dx))))

    
(unless (fboundp 'jm_setDy_1) (cl-defgeneric jm_setDy_1 (this p1)))
(cl-defmethod jm_setDy_1 ((this LazyImageRotationAnimation) l_dy)
  (let ()
    (cl-block jreturn
        (jm_setDy_1 (JR.lexicalField this 'f_animation) l_dy))))

    
(unless (fboundp 'jm_setMaxScale_2) (cl-defgeneric jm_setMaxScale_2 (this p1 p2)))
(cl-defmethod jm_setMaxScale_2 ((this LazyImageRotationAnimation) l_maxScaleX l_maxScaleY)
  (let ()
    (cl-block jreturn
        (jm_setMaxScale_2 (JR.lexicalField this 'f_animation) l_maxScaleX l_maxScaleY))))

    
(unless (fboundp 'jm_nextRotation_0) (cl-defgeneric jm_nextRotation_0 (this)))
(cl-defmethod jm_nextRotation_0 ((this LazyImageRotationAnimation))
  (let (l_rotationAnimation)
    (cl-block jreturn
        (setf l_rotationAnimation (JR.lexicalField this 'f_animation))
        (jm_nextRotation_0 l_rotationAnimation))))

    
(unless (fboundp 'jm_previousRotation_0) (cl-defgeneric jm_previousRotation_0 (this)))
(cl-defmethod jm_previousRotation_0 ((this LazyImageRotationAnimation))
  (let (l_rotationAnimation)
    (cl-block jreturn
        (setf l_rotationAnimation (JR.lexicalField this 'f_animation))
        (jm_previousRotation_0 l_rotationAnimation))))

    
(unless (fboundp 'jm_nextRotationX_0) (cl-defgeneric jm_nextRotationX_0 (this)))
(cl-defmethod jm_nextRotationX_0 ((this LazyImageRotationAnimation))
  (let (l_rotationAnimation)
    (cl-block jreturn
        (setf l_rotationAnimation (JR.lexicalField this 'f_animation))
        (jm_nextRotationX_0 l_rotationAnimation))))

    
(unless (fboundp 'jm_previousRotationX_0) (cl-defgeneric jm_previousRotationX_0 (this)))
(cl-defmethod jm_previousRotationX_0 ((this LazyImageRotationAnimation))
  (let (l_rotationAnimation)
    (cl-block jreturn
        (setf l_rotationAnimation (JR.lexicalField this 'f_animation))
        (jm_previousRotationX_0 l_rotationAnimation))))

    
(unless (fboundp 'jm_nextRotationZ_0) (cl-defgeneric jm_nextRotationZ_0 (this)))
(cl-defmethod jm_nextRotationZ_0 ((this LazyImageRotationAnimation))
  (let (l_rotationAnimation)
    (cl-block jreturn
        (setf l_rotationAnimation (JR.lexicalField this 'f_animation))
        (jm_nextRotationZ_0 l_rotationAnimation))))

    
(unless (fboundp 'jm_previousRotationZ_0) (cl-defgeneric jm_previousRotationZ_0 (this)))
(cl-defmethod jm_previousRotationZ_0 ((this LazyImageRotationAnimation))
  (let (l_rotationAnimation)
    (cl-block jreturn
        (setf l_rotationAnimation (JR.lexicalField this 'f_animation))
        (jm_previousRotationZ_0 l_rotationAnimation))))

    
(unless (fboundp 'jm_changeBasicColor_1) (cl-defgeneric jm_changeBasicColor_1 (this p1)))
(cl-defmethod jm_changeBasicColor_1 ((this LazyImageRotationAnimation) l_basicColor)
  (let ()
    (cl-block jreturn
        (jm_changeBasicColor_1 (JR.lexicalField this 'f_animation) l_basicColor))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getBasicColorP_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_getChangeBasicColor_0) (cl-defgeneric jm_getChangeBasicColor_0 (this)))
(cl-defmethod jm_getChangeBasicColor_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getChangeBasicColor_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_getChangeColor_0) (cl-defgeneric jm_getChangeColor_0 (this)))
(cl-defmethod jm_getChangeColor_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getChangeColor_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_getColor_0) (cl-defgeneric jm_getColor_0 (this)))
(cl-defmethod jm_getColor_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getColor_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_getDx_0) (cl-defgeneric jm_getDx_0 (this)))
(cl-defmethod jm_getDx_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getDx_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_getDy_0) (cl-defgeneric jm_getDy_0 (this)))
(cl-defmethod jm_getDy_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getDy_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_isThreed_0) (cl-defgeneric jm_isThreed_0 (this)))
(cl-defmethod jm_isThreed_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isThreed_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_nextFrame_0 (JR.lexicalField this 'f_animation)))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_reset_0 (JR.lexicalField this 'f_animation)))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this LazyImageRotationAnimation) l_index)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 (JR.lexicalField this 'f_animation) l_index))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFrame_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAnimationSize_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_previousFrame_0 (JR.lexicalField this 'f_animation)))))

    
(unless (fboundp 'jm_isLastFrame_0) (cl-defgeneric jm_isLastFrame_0 (this)))
(cl-defmethod jm_isLastFrame_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isLastFrame_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this LazyImageRotationAnimation) l_sequence)
  (let ()
    (cl-block jreturn
        (jm_setSequence_1 (JR.lexicalField this 'f_animation) l_sequence))))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSequence_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this LazyImageRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWidth_0 (JR.lexicalField this 'f_animation))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this LazyImageRotationAnimation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_paintXY_3 (JR.lexicalField this 'f_animation) l_graphics l_x l_y)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (cl-defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintThreedXYZ_4 ((this LazyImageRotationAnimation) l_graphics l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_animation) l_graphics l_x l_y l_z)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this LazyImageRotationAnimation))
  (let (l_commonSeps l_image)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_image (jm_getImage_0 (JR.lexicalField this 'f_animationInterfaceFactoryInterface)))
        (cl-return-from jreturn (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.superCall (quote RotationAnimation) (function jm_toString_0) this)) (slot-value l_commonSeps 'f_SPACE)) (jm_getName_0 l_image)) (slot-value l_commonSeps 'f_SPACE)) (JR.i32 (jm_getWidth_0 l_image))) (slot-value l_commonSeps 'f_SPACE)) (jm_getHeight_0 l_image)))))))
(JR.inheritStatics "LazyImageRotationAnimation" "RotationAnimation")


(JR.classPackage "LazyImageRotationAnimation" "org.allbinary.animation.image")

