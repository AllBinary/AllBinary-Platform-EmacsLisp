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

(defclass BaseMenuBehavior (JObject)
  ())

(defvar BaseMenuBehavior.jcell_instance :jnone)
(defun BaseMenuBehavior.jstatic_instance ()
  (when (eq BaseMenuBehavior.jcell_instance :jnone) (setq BaseMenuBehavior.jcell_instance nil) (setq BaseMenuBehavior.jcell_instance (BaseMenuBehavior.jnew_0)))
  BaseMenuBehavior.jcell_instance)
(defun BaseMenuBehavior.jset_instance (value) (setq BaseMenuBehavior.jcell_instance value))
(gv-define-simple-setter BaseMenuBehavior.jstatic_instance BaseMenuBehavior.jset_instance)

(defun BaseMenuBehavior.jnew_0 ()
  (let ((this (make-instance 'BaseMenuBehavior)))
    (BaseMenuBehavior.jinit_0 this)
    this))

(defun BaseMenuBehavior.jinit_0 (this)
  this)

    
(defun BaseMenuBehavior.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BaseMenuBehavior.jstatic_instance)))))

    
(unless (fboundp 'jm_onDisplayChangeEvent_2) (cl-defgeneric jm_onDisplayChangeEvent_2 (this p1 p2)))
(cl-defmethod jm_onDisplayChangeEvent_2 ((this BaseMenuBehavior) l_allBinaryGameCanvas l_displayChangeEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_initSpecialPaint_1) (cl-defgeneric jm_initSpecialPaint_1 (this p1)))
(cl-defmethod jm_initSpecialPaint_1 ((this BaseMenuBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn
        (jm_setNonBotPaintableP_1 l_allBinaryGameCanvas (NullPaintable.jm_getInstance_0)))))

    
(unless (fboundp 'jm_initMenu_1) (cl-defgeneric jm_initMenu_1 (this p1)))
(cl-defmethod jm_initMenu_1 ((this BaseMenuBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_updateMenu_1) (cl-defgeneric jm_updateMenu_1 (this p1)))
(cl-defmethod jm_updateMenu_1 ((this BaseMenuBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_popupMenu_1) (cl-defgeneric jm_popupMenu_1 (this p1)))
(cl-defmethod jm_popupMenu_1 ((this BaseMenuBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_closeMenu_1) (cl-defgeneric jm_closeMenu_1 (this p1)))
(cl-defmethod jm_closeMenu_1 ((this BaseMenuBehavior) l_allBinaryGameCanvas)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "BaseMenuBehavior" "org.allbinary.game.displayable.canvas")

