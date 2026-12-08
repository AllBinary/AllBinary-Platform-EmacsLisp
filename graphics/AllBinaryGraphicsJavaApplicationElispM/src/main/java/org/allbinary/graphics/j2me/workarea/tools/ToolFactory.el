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
;;;; package org.allbinary.graphics.j2me.workarea.tools

(defclass ToolFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_selectedTool :initform nil)
   (f_tool :initform nil)
   (f_SELECTED_LABEL :initform nil)))

(defvar ToolFactory.jcell_instance :jnone)
(defun ToolFactory.jstatic_instance ()
  (when (eq ToolFactory.jcell_instance :jnone) (setq ToolFactory.jcell_instance nil) (setq ToolFactory.jcell_instance (ToolFactory.jnew_0)))
  ToolFactory.jcell_instance)
(defun ToolFactory.jset_instance (value) (setq ToolFactory.jcell_instance value))
(gv-define-simple-setter ToolFactory.jstatic_instance ToolFactory.jset_instance)

(defun ToolFactory.jnew_0 ()
  (let ((this (make-instance 'ToolFactory)))
    (ToolFactory.jinit_0 this)
    this))

(defun ToolFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_selectedTool) nil)
    (setf (slot-value this 'f_tool) nil)
    (setf (slot-value this 'f_SELECTED_LABEL) "Selected: ")
  this)

    
(defun ToolFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ToolFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_setSelectedTool_1) (cl-defgeneric jm_setSelectedTool_1 (this p1)))
(cl-defmethod jm_setSelectedTool_1 ((this ToolFactory) l_tool)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setStatus_1 (StatusFactory.jm_getInstance_0) (JR.concat (JR.lexicalField this 'f_SELECTED_LABEL) l_tool))
            (setf (JR.lexicalField this 'f_tool) l_tool)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setSelectionTool" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getSelectedToolFactory_0) (cl-defgeneric jm_getSelectedToolFactory_0 (this)))
(cl-defmethod jm_getSelectedToolFactory_0 ((this ToolFactory))
  (let ()
    (cl-block jreturn
        (jm_setStatus_1 (StatusFactory.jm_getInstance_0) (JR.concat "Tool In Use: " (JR.lexicalField this 'f_tool)))
        (if (not (null (JR.lexicalField this 'f_tool)))
            (progn
            (setf (JR.lexicalField this 'f_selectedTool) (jm_getInstance_1 (GraphicItemFactory.jm_getInstance_0) (JR.lexicalField this 'f_tool)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "New Tool: " (JR.str (JR.lexicalField this 'f_selectedTool))) this "getSelectedToolFactory")
            (cl-return-from jreturn (JR.lexicalField this 'f_selectedTool)))
            (progn
            (cl-return-from jreturn nil))))))


(JR.classPackage "ToolFactory" "org.allbinary.graphics.j2me.workarea.tools")

