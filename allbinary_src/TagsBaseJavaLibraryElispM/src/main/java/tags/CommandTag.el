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
;;;; package tags

(defclass CommandTag (CustomTagSupport)
  ((f_tagStrings :initform nil)
   (f_command :initform nil)))

    
(defun CommandTag.jnew_0 ()
  (let ((this (make-instance 'CommandTag)))
    (CommandTag.jinit_0 this)
    this))

(defun CommandTag.jinit_0 (this)
  (JR.superInit "CustomTagSupport" 0 this)
    (setf (slot-value this 'f_tagStrings) (TagStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setCommand_1) (cl-defgeneric jm_setCommand_1 (this p1)))
(cl-defmethod jm_setCommand_1 ((this CommandTag) l_command)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_command) l_command))))

    
(unless (fboundp 'jm_getCommand_0) (cl-defgeneric jm_getCommand_0 (this)))
(cl-defmethod jm_getCommand_0 ((this CommandTag))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_command)))))
(JR.inheritStatics "CommandTag" "CustomTagSupport")


(JR.classPackage "CommandTag" "tags")

