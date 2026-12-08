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
;;;; package org.allbinary.servlet.file

(defclass DownloadFileServlet (HttpServlet)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_DOWNLOAD :initform nil)
   (f_DEFAULT_BUFFER_SIZE :initform 0)))

(defun DownloadFileServlet.jnew_0 ()
  (let ((this (make-instance 'DownloadFileServlet)))
    (DownloadFileServlet.jinit_0 this)
    this))

(defun DownloadFileServlet.jinit_0 (this)
  (JR.superInit "HttpServlet" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_DOWNLOAD) "download")
    (setf (slot-value this 'f_DEFAULT_BUFFER_SIZE) 16384)
  this)

    
(unless (fboundp 'jm_processRequest_2) (cl-defgeneric jm_processRequest_2 (this p1 p2)))
(cl-defmethod jm_processRequest_2 ((this DownloadFileServlet) l_request l_response)
  (let (l_inputStream l_requestPath l_beginIndex l_filePath l_file l_hashMap l_authenticationHelper l_contentType l_stringBuffer)
    (cl-block jreturn
        (setf l_inputStream nil)
        (unwind-protect (condition-case jcaught (progn
            (jm_init_1 (BlisketServletUtil.jm_getInstance_0) l_request)
            (setf l_requestPath (jm_getRequestURI_0 l_request))
            (if (null l_requestPath)
                (progn
                (jm_sendError_1 l_response (HttpServletResponse.jstatic_SC_NOT_FOUND))
                (cl-return-from jreturn)))
            (setf l_beginIndex (JR.indexOf l_requestPath (JR.lexicalField this 'f_DOWNLOAD)))
            (setf l_filePath (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (if (>= l_beginIndex 0)
                (progn
                (setf l_filePath (JR.substring l_requestPath (JR.i32 (+ l_beginIndex (length (JR.lexicalField this 'f_DOWNLOAD)))))))
                (progn
                (jm_sendError_1 l_response (HttpServletResponse.jstatic_SC_NOT_FOUND))))
            (setf l_file (AbFile.jm_createAbFile_1 (JR.concat (URLGLOBALS.jm_getWebappPath_0) l_filePath)))
            (if (not (jm_exists_0 l_file))
                (progn
                (jm_sendError_1 l_response (HttpServletResponse.jstatic_SC_NOT_FOUND))
                (cl-return-from jreturn)))
            (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_authenticationHelper (jm_getInstance_2 (AuthenticationHelperFactory.jnew_0) l_hashMap l_request))
            (if (jm_isAuthenticated_0 l_authenticationHelper)
                (progn
                (if (jm_isAuthorized_2 (AuthenticationHelperUtil.jm_getInstance_0) l_authenticationHelper l_filePath)
                    (progn
                    (setf l_inputStream (jm_getFile_1 (CloudStreamUtil.jm_getInstance_0) l_file))
                    (setf l_contentType (jm_getMimeType_1 (jm_getServletContext_0 this) (jm_getName_0 l_file)))
                    (if (null l_contentType)
                        (progn
                        (setf l_contentType "application/octet-stream")))
                    (jm_reset_0 l_response)
                    (jm_setBufferSize_1 l_response (JR.lexicalField this 'f_DEFAULT_BUFFER_SIZE))
                    (jm_setContentType_1 l_response l_contentType)
                    (jm_setHeader_2 l_response "Content-Length" (JR.str (jm_length_0 l_file)))
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer (JR.unescape "attachment; filename=\\\""))
                    (jm_append_1 l_stringBuffer (jm_getName_0 l_file))
                    (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_QUOTE))
                    (jm_setHeader_2 l_response "Content-Disposition" (jm_toString_0 l_stringBuffer))
                    (jm_get_3 (StreamUtil.jm_getInstance_0) l_inputStream (jm_getOutputStream_0 l_response) (JR.tagArray "B" (JR.newArray 0 16348))))
                    (progn
                    (jm_sendError_2 l_response (HttpServletResponse.jstatic_SC_UNAUTHORIZED) "You are not Authorized"))))
                (progn
                (jm_sendError_2 l_response (HttpServletResponse.jstatic_SC_UNAUTHORIZED) "Please Login")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "processRequest()" l_e)))
            (jm_sendError_1 l_response (HttpServletResponse.jstatic_SC_NOT_FOUND)))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) (jm_getOutputStream_0 l_response))
            (if (not (jm_close_1 (StreamUtil.jm_getInstance_0) l_inputStream))
                (progn
                nil)))))))

    
(unless (fboundp 'jm_doGet_2) (cl-defgeneric jm_doGet_2 (this p1 p2)))
(cl-defmethod jm_doGet_2 ((this DownloadFileServlet) l_request l_response)
  (let ()
    (cl-block jreturn
        (jm_processRequest_2 this l_request l_response))))

    
(unless (fboundp 'jm_doPost_2) (cl-defgeneric jm_doPost_2 (this p1 p2)))
(cl-defmethod jm_doPost_2 ((this DownloadFileServlet) l_request l_response)
  (let ()
    (cl-block jreturn
        (jm_processRequest_2 this l_request l_response))))

    
(unless (fboundp 'jm_getServletInfo_0) (cl-defgeneric jm_getServletInfo_0 (this)))
(cl-defmethod jm_getServletInfo_0 ((this DownloadFileServlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "Serves Up Cloud Files"))))
(JR.inheritStatics "DownloadFileServlet" "HttpServlet")


(JR.classPackage "DownloadFileServlet" "org.allbinary.servlet.file")

