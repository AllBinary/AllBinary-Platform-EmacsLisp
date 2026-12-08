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
;;;; package org.allbinary.servlet

(defclass MagicalImageServlet (HttpServlet)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(defun MagicalImageServlet.jnew_0 ()
  (let ((this (make-instance 'MagicalImageServlet)))
    (MagicalImageServlet.jinit_0 this)
    this))

(defun MagicalImageServlet.jinit_0 (this)
  (JR.superInit "HttpServlet" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_processRequest_2) (cl-defgeneric jm_processRequest_2 (this p1 p2)))
(cl-defmethod jm_processRequest_2 ((this MagicalImageServlet) l_request l_response)
  (let (l_inputStream l_requestURI l_file l_outputStream l_byteArray)
    (cl-block jreturn
        (setf l_inputStream nil)
        (unwind-protect (condition-case jcaught (progn
            (jm_init_1 (BlisketServletUtil.jm_getInstance_0) l_request)
            (setf l_requestURI (jm_getRequestURI_0 l_request))
            (setf l_file (AbFile.jm_createAbFile_1 (JR.concat (URLGLOBALS.jm_getWebappPath_0) l_requestURI)))
            (setf l_inputStream (jm_getFileAnyWhere_1 (CloudStreamUtil.jm_getInstance_0) l_file))
            (setf l_outputStream (ByteArrayOutputStream.jnew_1 8000))
            (setf l_byteArray (jm_getByteArray_3 (StreamUtil.jm_getInstance_0) l_inputStream l_outputStream (JR.tagArray "B" (JR.newArray 0 16384))))
            (jm_setContentType_1 l_response "image/jpeg;charset=utf-8")
            (jm_write_1 (jm_getOutputStream_0 l_response) l_byteArray)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "processRequest()" l_e))))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) (jm_getOutputStream_0 l_response))
            (if (not (jm_close_1 (StreamUtil.jm_getInstance_0) l_inputStream))
                (progn
                (jm_sendError_1 l_response (HttpServletResponse.jstatic_SC_NOT_FOUND)))))))))

    
(unless (fboundp 'jm_doGet_2) (cl-defgeneric jm_doGet_2 (this p1 p2)))
(cl-defmethod jm_doGet_2 ((this MagicalImageServlet) l_request l_response)
  (let ()
    (cl-block jreturn
        (jm_processRequest_2 this l_request l_response))))

    
(unless (fboundp 'jm_doPost_2) (cl-defgeneric jm_doPost_2 (this p1 p2)))
(cl-defmethod jm_doPost_2 ((this MagicalImageServlet) l_request l_response)
  (let ()
    (cl-block jreturn
        (jm_processRequest_2 this l_request l_response))))

    
(unless (fboundp 'jm_getServletInfo_0) (cl-defgeneric jm_getServletInfo_0 (this)))
(cl-defmethod jm_getServletInfo_0 ((this MagicalImageServlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "Serves Up Image From Local or Cloud"))))
(JR.inheritStatics "MagicalImageServlet" "HttpServlet")


(JR.classPackage "MagicalImageServlet" "org.allbinary.servlet")

