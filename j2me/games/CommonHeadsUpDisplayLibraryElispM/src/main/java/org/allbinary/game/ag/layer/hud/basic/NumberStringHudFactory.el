;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.ag.layer.hud.basic

(defclass NumberStringHudFactory (JObject)
  ((f_NULL_NUMBER_STRING_HUD :initform nil)))

(defvar NumberStringHudFactory.jcell_instance :jnone)
(defun NumberStringHudFactory.jstatic_instance ()
  (when (eq NumberStringHudFactory.jcell_instance :jnone) (setq NumberStringHudFactory.jcell_instance nil) (setq NumberStringHudFactory.jcell_instance (NullUtil.jm_getInstance_0)))
  NumberStringHudFactory.jcell_instance)
(defun NumberStringHudFactory.jset_instance (value) (setq NumberStringHudFactory.jcell_instance value))
(gv-define-simple-setter NumberStringHudFactory.jstatic_instance NumberStringHudFactory.jset_instance)

(defun NumberStringHudFactory.jnew_0 ()
  (let ((this (make-instance 'NumberStringHudFactory)))
    (NumberStringHudFactory.jinit_0 this)
    this))

(defun NumberStringHudFactory.jinit_0 (this)
    (setf (slot-value this 'f_NULL_NUMBER_STRING_HUD) (jm_createHud_0 this))
  this)

    
(defun NumberStringHudFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (NumberStringHudFactory.jstatic_instance) (NullUtil.jm_getInstance_0))
            (progn
            (setf (NumberStringHudFactory.jstatic_instance) (NumberStringHudFactory.jnew_0))))
        (cl-return-from jreturn (NumberStringHudFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_createHud_0) (cl-defgeneric jm_createHud_0 (this)))
(cl-defmethod jm_createHud_0 ((this NumberStringHudFactory))
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (NumberStringHud.jnew_6 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) 9 (slot-value (BasicHudFactory.jm_getInstance_0) 'f_ABSOLUTE) 1 0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_NULL_COLOR)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e)
            (JR.throw (JR.newException "RuntimeException")))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "NumberStringHudFactory" "org.allbinary.game.ag.layer.hud.basic")

