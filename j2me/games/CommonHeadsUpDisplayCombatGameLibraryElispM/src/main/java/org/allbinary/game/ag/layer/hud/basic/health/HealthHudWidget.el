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
;;;; package org.allbinary.game.ag.layer.hud.basic.health

(defclass HealthHudWidget (BasicHud)
  ((f_healthScale :initform 0)
   (f_animationInterface :initform nil)
   (f_healthInterface :initform nil)
   (f_max :initform 0)
   (f_xArray :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_slowBeatTimeDelayHelper :initform nil)
   (f_mediumBeatTimeDelayHelper :initform nil)
   (f_fastBeatTimeDelayHelper :initform nil)))

(JR.registerInterfaces (quote HealthHudWidget) (quote (PaintableInterface HealthListenerInterface )))

    
(defun HealthHudWidget.jnew_4 (l_animationInterface l_healthInterface l_location l_direction)
  (let ((this (make-instance 'HealthHudWidget)))
    (HealthHudWidget.jinit_4 this l_animationInterface l_healthInterface l_location l_direction)
    this))

(defun HealthHudWidget.jinit_4 (this l_animationInterface l_healthInterface l_location l_direction)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicHud" 4 this l_location l_direction 2 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))
    
    
    
    
    
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_timeDelayHelper) (NoTimeDelayHelper.jstatic_SINGLETON))
    (setf (slot-value this 'f_slowBeatTimeDelayHelper) (TimeDelayHelper.jnew_1 1280))
    (setf (slot-value this 'f_mediumBeatTimeDelayHelper) (TimeDelayHelper.jnew_1 640))
    (setf (slot-value this 'f_fastBeatTimeDelayHelper) (TimeDelayHelper.jnew_1 320)) nil)
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface)
        (setf (JR.lexicalField this 'f_healthInterface) l_healthInterface)
        (jm_addListener_1 (JR.lexicalField this 'f_healthInterface) this)
        (setf (JR.lexicalField this 'f_healthScale) (JR.i32 (+ (JR.idiv (jm_getMaxHealth_0 (JR.lexicalField this 'f_healthInterface)) 6) 1)))
        (jm_onHealthChange_0 this)
        (setf (JR.lexicalField this 'f_updateMaxWidth) (JR.i32 (* (jm_getMaxHealth_0 l_healthInterface) 16)))
        (setf (JR.lexicalField this 'f_updateMaxHeight) 16)
        (setf (JR.lexicalField this 'f_xArray) (JR.tagArray "I" (JR.newArray 0 30)))
        (jm_update_0 this)))
  this)

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this HealthHudWidget))
  (let (l_index)
    (cl-block jreturn
        (if (not (null (JR.lexicalField this 'f_xArray)))
            (progn
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_xArray)))
                    (cl-block jcontinue
                (setf (aref (JR.lexicalField this 'f_xArray) l_index) (JR.i32 (+ (jm_getX_0 this) (JR.i32 (* l_index 16))))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))))))

    
(unless (fboundp 'jm_setX_1) (cl-defgeneric jm_setX_1 (this p1)))
(cl-defmethod jm_setX_1 ((this HealthHudWidget) l_x)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicHud) (function jm_setX_1) this l_x)
        (jm_update_0 this))))

    
(unless (fboundp 'jm_onHealthChange_0) (cl-defgeneric jm_onHealthChange_0 (this)))
(cl-defmethod jm_onHealthChange_0 ((this HealthHudWidget))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_max) (JR.idiv (jm_getHealth_0 (JR.lexicalField this 'f_healthInterface)) (JR.lexicalField this 'f_healthScale)))
        (setf (JR.lexicalField this 'f_timeDelayHelper) (NoTimeDelayHelper.jstatic_SINGLETON))
        (if (and (<= (JR.lexicalField this 'f_max) 1) (jm_isAlive_0 (JR.lexicalField this 'f_healthInterface)))
            (progn
            (setf (JR.lexicalField this 'f_max) 1)
            (if (> (JR.i32 (- (JR.lexicalField this 'f_healthScale) (jm_getHealth_0 (JR.lexicalField this 'f_healthInterface)))) (JR.idiv (JR.i32 (* (JR.lexicalField this 'f_healthScale) 2)) 3))
                (progn
                (setf (JR.lexicalField this 'f_timeDelayHelper) (JR.lexicalField this 'f_slowBeatTimeDelayHelper)))
                (if (> (JR.i32 (- (JR.lexicalField this 'f_healthScale) (jm_getHealth_0 (JR.lexicalField this 'f_healthInterface)))) (JR.idiv (JR.lexicalField this 'f_healthScale) 3))
                (progn
                (setf (JR.lexicalField this 'f_timeDelayHelper) (JR.lexicalField this 'f_mediumBeatTimeDelayHelper)))
                (progn
                (setf (JR.lexicalField this 'f_timeDelayHelper) (JR.lexicalField this 'f_fastBeatTimeDelayHelper))))))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this HealthHudWidget) l_graphics)
  (let (l_index)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_max))
                (cl-block jcontinue
            (if (jm_isTime_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))
                (progn
                (jm_paintXY_3 (JR.lexicalField this 'f_animationInterface) l_graphics (aref (JR.lexicalField this 'f_xArray) l_index) (jm_getY_0 this)))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this HealthHudWidget) l_graphics)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "HealthHudWidget" "BasicHud")
(JR.inheritStatics "HealthHudWidget" "PaintableInterface")
(JR.inheritStatics "HealthHudWidget" "HealthListenerInterface")


(JR.classPackage "HealthHudWidget" "org.allbinary.game.ag.layer.hud.basic.health")

