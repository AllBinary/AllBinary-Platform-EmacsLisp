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
;;;; package org.allbinary.game.displayable.canvas

(defclass InGameMenuBehavior (BaseMenuBehavior)
  ())

(defvar InGameMenuBehavior.jcell_instanceC :jnone)
(defun InGameMenuBehavior.jstatic_instanceC ()
  (when (eq InGameMenuBehavior.jcell_instanceC :jnone) (setq InGameMenuBehavior.jcell_instanceC nil) (setq InGameMenuBehavior.jcell_instanceC (InGameMenuBehavior.jnew_0)))
  InGameMenuBehavior.jcell_instanceC)
(defun InGameMenuBehavior.jset_instanceC (value) (setq InGameMenuBehavior.jcell_instanceC value))
(gv-define-simple-setter InGameMenuBehavior.jstatic_instanceC InGameMenuBehavior.jset_instanceC)

(defun InGameMenuBehavior.jnew_0 ()
  (let ((this (make-instance 'InGameMenuBehavior)))
    (InGameMenuBehavior.jinit_0 this)
    this))

(defun InGameMenuBehavior.jinit_0 (this)
  (JR.superInit "BaseMenuBehavior" 0 this)
  this)

    
(defun InGameMenuBehavior.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InGameMenuBehavior.jstatic_instanceC)))))

    
(unless (fboundp 'jm_onDisplayChangeEvent_2) (cl-defgeneric jm_onDisplayChangeEvent_2 (this p1 p2)))
(cl-defmethod jm_onDisplayChangeEvent_2 ((this InGameMenuBehavior) l_allBinaryGameCanvas l_displayChangeEvent)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas))) (and l_displayChangeEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'DisplayChangeEvent) (not (JR.instanceOf l_displayChangeEvent 'DisplayChangeEvent)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_updateMenuFromEvent_1 l_allBinaryGameCanvas l_displayChangeEvent)))))

    
(unless (fboundp 'jm_initSpecialPaint_1) (cl-defgeneric jm_initSpecialPaint_1 (this p1)))
(cl-defmethod jm_initSpecialPaint_1 ((this InGameMenuBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setNonBotPaintableP_1 l_allBinaryGameCanvas (GameCanvasNonBotPaintable.jnew_1 l_allBinaryGameCanvas))))))

    
(unless (fboundp 'jm_initMenu_1) (cl-defgeneric jm_initMenu_1 (this p1)))
(cl-defmethod jm_initMenu_1 ((this InGameMenuBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_initMenu2_0 l_allBinaryGameCanvas)))))

    
(unless (fboundp 'jm_updateMenu_1) (cl-defgeneric jm_updateMenu_1 (this p1)))
(cl-defmethod jm_updateMenu_1 ((this InGameMenuBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_initMenu2_0 l_allBinaryGameCanvas)))))

    
(unless (fboundp 'jm_popupMenu_1) (cl-defgeneric jm_popupMenu_1 (this p1)))
(cl-defmethod jm_popupMenu_1 ((this InGameMenuBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_popupMenu2_0 l_allBinaryGameCanvas)))))

    
(unless (fboundp 'jm_closeMenu_1) (cl-defgeneric jm_closeMenu_1 (this p1)))
(cl-defmethod jm_closeMenu_1 ((this InGameMenuBehavior) l_allBinaryGameCanvas)
  (if (or (and l_allBinaryGameCanvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameCanvas) (not (JR.instanceOf l_allBinaryGameCanvas 'AllBinaryGameCanvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_closeMenu2_0 l_allBinaryGameCanvas)))))
(JR.inheritStatics "InGameMenuBehavior" "BaseMenuBehavior")


(JR.classPackage "InGameMenuBehavior" "org.allbinary.game.displayable.canvas")

