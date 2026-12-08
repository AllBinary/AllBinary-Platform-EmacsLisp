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
;;;; package org.allbinary.input.automation.log

(defclass FrameLog (JObject)
  ((f_frame :initform nil)
   (f_infoStringBuffer :initform nil)
   (f_actionsStringBuffer :initform nil)))

(defvar FrameLog.jcell_frameBytes :jnone)
(defun FrameLog.jstatic_frameBytes ()
  (when (eq FrameLog.jcell_frameBytes :jnone) (setq FrameLog.jcell_frameBytes nil) (setq FrameLog.jcell_frameBytes (JR.getBytes (JR.newString "Frame: "))))
  FrameLog.jcell_frameBytes)
(defun FrameLog.jset_frameBytes (value) (setq FrameLog.jcell_frameBytes value))
(gv-define-simple-setter FrameLog.jstatic_frameBytes FrameLog.jset_frameBytes)

(defvar FrameLog.jcell_info :jnone)
(defun FrameLog.jstatic_info ()
  (when (eq FrameLog.jcell_info :jnone) (setq FrameLog.jcell_info nil) (setq FrameLog.jcell_info (JR.getBytes (JR.newString (JR.unescape "Info: \\n")))))
  FrameLog.jcell_info)
(defun FrameLog.jset_info (value) (setq FrameLog.jcell_info value))
(gv-define-simple-setter FrameLog.jstatic_info FrameLog.jset_info)

(defvar FrameLog.jcell_actions :jnone)
(defun FrameLog.jstatic_actions ()
  (when (eq FrameLog.jcell_actions :jnone) (setq FrameLog.jcell_actions nil) (setq FrameLog.jcell_actions (JR.getBytes (JR.newString (JR.unescape "Actions: \\n")))))
  FrameLog.jcell_actions)
(defun FrameLog.jset_actions (value) (setq FrameLog.jcell_actions value))
(gv-define-simple-setter FrameLog.jstatic_actions FrameLog.jset_actions)

    
(defun FrameLog.jnew_1 (l_frame)
  (let ((this (make-instance 'FrameLog)))
    (FrameLog.jinit_1 this l_frame)
    this))

(defun FrameLog.jinit_1 (this l_frame)
    
    (setf (slot-value this 'f_infoStringBuffer) (StringMaker.jnew_0))
    (setf (slot-value this 'f_actionsStringBuffer) (StringMaker.jnew_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_frame) l_frame)))
  this)

    
(unless (fboundp 'jm_addInfo_1) (cl-defgeneric jm_addInfo_1 (this p1)))
(cl-defmethod jm_addInfo_1 ((this FrameLog) l_infoString)
  (let ()
    (cl-block jreturn
        (jm_append_1 (JR.lexicalField this 'f_infoStringBuffer) l_infoString))))

    
(unless (fboundp 'jm_addActions_1) (cl-defgeneric jm_addActions_1 (this p1)))
(cl-defmethod jm_addActions_1 ((this FrameLog) l_vectorOfStrings)
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_vectorOfStrings))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_addAction_1 this (jm_get_1 l_vectorOfStrings l_index)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_addAction_1) (cl-defgeneric jm_addAction_1 (this p1)))
(cl-defmethod jm_addAction_1 ((this FrameLog) l_action)
  (let ()
    (cl-block jreturn
        (jm_append_1 (JR.lexicalField this 'f_actionsStringBuffer) l_action)
        (jm_append_1 (JR.lexicalField this 'f_actionsStringBuffer) (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)))))

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this FrameLog))
  (let (l_filePathStringBuffer l_filePath l_fileOutputStream)
    (cl-block jreturn
        (setf l_filePathStringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_filePathStringBuffer (ImageOutputData.jstatic_SAVE_PATH))
        (jm_append_1 l_filePathStringBuffer (LongUtil.jm_fillIn_1 (jm_toString_0 (JR.lexicalField this 'f_frame))))
        (jm_append_1 l_filePathStringBuffer ".txt")
        (setf l_filePath (jm_toString_0 l_filePathStringBuffer))
        (setf l_fileOutputStream (FileOutputStream.jnew_1 (File.jnew_1 l_filePath)))
        (jm_write_1 l_fileOutputStream (FrameLog.jstatic_frameBytes))
        (jm_write_1 l_fileOutputStream (JR.getBytes (jm_toString_0 (jm_getFrame_0 this))))
        (jm_write_1 l_fileOutputStream 10)
        (jm_write_1 l_fileOutputStream (FrameLog.jstatic_info))
        (jm_write_1 l_fileOutputStream (JR.getBytes (jm_toString_0 (JR.lexicalField this 'f_infoStringBuffer))))
        (jm_write_1 l_fileOutputStream 10)
        (jm_write_1 l_fileOutputStream (FrameLog.jstatic_actions))
        (jm_write_1 l_fileOutputStream (JR.getBytes (jm_toString_0 (JR.lexicalField this 'f_actionsStringBuffer))))
        (jm_close_0 l_fileOutputStream))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this FrameLog))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_frame)))))


(JR.classPackage "FrameLog" "org.allbinary.input.automation.log")

